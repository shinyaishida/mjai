$LOAD_PATH.unshift(File.dirname(__FILE__) + "/../lib")

require "test/unit"
require "tmpdir"
require "fileutils"

require "mjai/tcp_active_game_server"


class TC_TCPActiveGameServer < Test::Unit::TestCase

    def test_maybe_open_creates_missing_log_dir()
      Dir.mktmpdir() do |dir|
        path = File.join(dir, "log", "nested", "game.mjson")
        server = Mjai::TCPActiveGameServer.allocate()
        server.maybe_open(path, "w") do |out|
          out.puts("{}")
        end
        assert(File.directory?(File.dirname(path)))
        assert_equal("{}\n", File.read(path))
      end
    end

    def test_maybe_open_without_path_yields_nil()
      server = Mjai::TCPActiveGameServer.allocate()
      yielded = :not_called
      server.maybe_open(nil, "w") do |out|
        yielded = out
      end
      assert_nil(yielded)
    end

end

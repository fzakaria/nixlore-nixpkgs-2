From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3.9-watchdog-2.1.6` testing phase fails
Date: Tue, 23 Nov 2021 22:03:55 +0000
Message-ID: <147170.c977208454@nixpkgs.nixlore.dev>
In-Reply-To: <147170@nixpkgs.nixlore.dev>
References: <147170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147170#issuecomment-977208454
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the test failure on x86_64 locally.

```bash
[...]
tests/test_events.py::test_file_system_event_handler_dispatch PASSED     [ 33%]
tests/test_inotify_buffer.py::test_move_from PASSED                      [ 34%]
tests/test_inotify_buffer.py::test_move_to PASSED                        [ 35%]
tests/test_inotify_buffer.py::test_move_internal PASSED                  [ 36%]
tests/test_inotify_buffer.py::test_move_internal_batch PASSED            [ 37%]
tests/test_inotify_buffer.py::test_delete_watched_directory PASSED       [ 38%]
tests/test_inotify_buffer.py::test_close_should_terminate_thread PASSED  [ 39%]
tests/test_inotify_c.py::test_late_double_deletion PASSED                [ 40%]
[...]
````

Tests are passing on Hydra, too.

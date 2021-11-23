From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3.9-watchdog-2.1.6` testing phase fails
Date: Tue, 23 Nov 2021 18:58:14 +0000
Message-ID: <147170.c977019922@nixpkgs.nixlore.dev>
In-Reply-To: <147170@nixpkgs.nixlore.dev>
References: <147170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147170#issuecomment-977019922
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

better error message
```
python3.9-watchdog> E       AssertionError: assert not ['/nix/store/93x6vyn8h1r6qricjvhnvcxmmw672w13-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/threadexcepti...ead_events\n    event_buffer = os.read(self._inotify_fd, event_buffer_size)\nOSError: [Errno 9] Bad file descriptor\n']
python3.9-watchdog> filename   = '/nix/store/93x6vyn8h1r6qricjvhnvcxmmw672w13-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/threadexception.py'
python3.9-watchdog> message    = 'Exception in thread Thread-48\n\nTraceback (most recent call last):\n  File "/nix/store/yl510xpzpr17dsarb4mammnm829bw...read_events\n    event_buffer = os.read(self._inotify_fd, event_buffer_size)\nOSError: [Errno 9] Bad file descriptor\n'
python3.9-watchdog> recwarn    = WarningsRecorder(record=True)
python3.9-watchdog> warning    = <warnings.WarningMessage object at 0x7ffff66672e0>
python3.9-watchdog> warnings   = ['/nix/store/93x6vyn8h1r6qricjvhnvcxmmw672w13-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/threadexcepti...ead_events\n    event_buffer = os.read(self._inotify_fd, event_buffer_size)\nOSError: [Errno 9] Bad file descriptor\n']
python3.9-watchdog> tests/conftest.py:55: AssertionError
python3.9-watchdog> ===Flaky Test Report===
python3.9-watchdog> test_delayed_get passed 1 out of the required 1 times. Success!
python3.9-watchdog> test_nondelayed_get passed 1 out of the required 1 times. Success!
python3.9-watchdog> test_create passed 1 out of the required 1 times. Success!
python3.9-watchdog> test_close passed 1 out of the required 1 times. Success!
python3.9-watchdog> test_create_wrong_encoding passed 1 out of the required 1 times. Success!
python3.9-watchdog> test_delete passed 1 out of the required 1 times. Success!
python3.9-watchdog> test_modify passed 1 out of the required 1 times. Success!
python3.9-watchdog> test_chmod passed 1 out of the required 1 times. Success!
python3.9-watchdog> test_move passed 1 out of the required 1 times. Success!
python3.9-watchdog> test_case_change passed 1 out of the required 1 times. Success!
python3.9-watchdog> test_move_to passed 1 out of the required 1 times. Success!
python3.9-watchdog> test_move_from passed 1 out of the required 1 times. Success!
python3.9-watchdog> test_separate_consecutive_moves passed 1 out of the required 1 times. Success!
python3.9-watchdog> test_delete_self passed 1 out of the required 1 times. Success!
python3.9-watchdog> test_passing_unicode_should_give_unicode passed 1 out of the required 1 times. Success!
python3.9-watchdog> test_recursive_on passed 1 out of the required 1 times. Success!
python3.9-watchdog> test_recursive_off passed 1 out of the required 1 times. Success!
python3.9-watchdog> test_file_lifecyle passed 1 out of the required 1 times. Success!
python3.9-watchdog> ===End Flaky Test Report===
python3.9-watchdog> =========================== short test summary info ============================
python3.9-watchdog> ERROR tests/test_inotify_buffer.py::test_move_internal_batch - AssertionError...
python3.9-watchdog> =================== 107 passed, 5 skipped, 1 error in 53.13s ===================
```

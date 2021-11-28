From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3.9-watchdog-2.1.6` testing phase fails
Date: Sun, 28 Nov 2021 09:36:01 +0000
Message-ID: <147170.c981053438@nixpkgs.nixlore.dev>
In-Reply-To: <147170@nixpkgs.nixlore.dev>
References: <147170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147170#issuecomment-981053438
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests are failing on `python-unstable`.

```bash
error: builder for '/nix/store/l778b7rclagixrsyq9f5g5pljd0385dj-python3.9-watchdog-2.1.6.drv' failed with exit code 1;
       last 10 log lines:
       > test_passing_unicode_should_give_unicode passed 1 out of the required 1 times. Success!
       > test_recursive_on passed 1 out of the required 1 times. Success!
       > test_recursive_off passed 1 out of the required 1 times. Success!
       > test_file_lifecyle passed 1 out of the required 1 times. Success!
       >
       > ===End Flaky Test Report===
       > =========================== short test summary info ============================
       > ERROR tests/test_inotify_buffer.py::test_move_to - AssertionError: assert not...
       > ERROR tests/test_inotify_buffer.py::test_close_should_terminate_thread - Asse...
       > ================== 107 passed, 5 skipped, 2 errors in 37.99s ===================
       For full logs, run 'nix log /nix/store/l778b7rclagixrsyq9f5g5pljd0385dj-python3.9-watchdog-2.1.6.drv'.
```

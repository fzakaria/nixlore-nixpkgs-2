From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastavro: init at 1.4.4
Date: Tue, 14 Sep 2021 19:37:26 +0000
Message-ID: <137685.c919456920@nixpkgs.nixlore.dev>
In-Reply-To: <137685@nixpkgs.nixlore.dev>
References: <137685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137685#issuecomment-919456920
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curious failure for me on python 3.8:
```
builder for '/nix/store/cwcxigjmqxgrni8i3i3q5w8sfw2xlkp7-python3.8-fastavro-1.4.4.drv' failed with exit code 1; last 10 log lines:
    File "/nix/store/66p7i56lg3zzp7nj6g0fywb704ihp4iy-python3-3.8.11/lib/python3.8/contextlib.py", line 7, in <module>
      from types import MethodType
  ImportError: cannot import name 'MethodType' from partially initialized module 'types' (most likely due to a circular import) (/build/source/fastavro/types.py)
  =========================== short test summary info ============================
  FAILED tests/test_main_cli.py::test_cli_record_output - subprocess.CalledProc...
  FAILED tests/test_main_cli.py::test_cli_stream_input - subprocess.CalledProce...
  FAILED tests/test_main_cli.py::test_cli_arg_metadata - subprocess.CalledProce...
  FAILED tests/test_main_cli.py::test_cli_arg_schema - subprocess.CalledProcess...
  FAILED tests/test_main_cli.py::test_cli_arg_codecs - subprocess.CalledProcess...
  ============ 5 failed, 573 passed, 6 skipped, 1 deselected in 4.30s ============
```

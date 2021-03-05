From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Fri, 05 Mar 2021 17:50:09 +0000
Message-ID: <115016.c791580114@nixpkgs.nixlore.dev>
In-Reply-To: <115016@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#issuecomment-791580114
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a problem I can reproduce on aarch64, where a test times out, maybe multiple.

I'm stuck on a Raspberry Pi at 99 %. I guess that the timeout is coming as well.
```bash
builder for '/nix/store/5952fjjxy1hlgij5rmdrcdkkx4biwg17-python3.7-zigpy-znp-0.4.0.drv' failed with exit code 1; last 10 log lines:
  
  final      = True
  input      = b''
  self       = <encodings.utf_8.IncrementalDecoder object at 0x7ff5f367d0>
  
  /nix/store/dxmx8nx86d45g3wnp6xvrs8l8wsclc1r-python3-3.7.10/lib/python3.7/codecs.py:319: Failed
  =========================== short test summary info ============================
  FAILED tests/application/test_requests.py::test_request_concurrency[FormedLaunchpadCC26X2R1]
  ERROR tests/tools/test_nvram.py::test_nvram_write[ResetZStack3CC2531] - Faile...
  ============== 1 failed, 334 passed, 1 error in 260.87s (0:04:20) ==============
[...]
[1/0/2 built (1 failed), 0.0 MiB DL] building homeassistant-2021.3.0 (pytestCheckPhase): ........................................................................ [ 99%]
```

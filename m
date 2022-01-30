From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] perlPackages.ImageExifTool: 12.29 -> 12.39
Date: Sun, 30 Jan 2022 00:04:51 +0000
Message-ID: <157323.c1025011166@nixpkgs.nixlore.dev>
In-Reply-To: <157323@nixpkgs.nixlore.dev>
References: <157323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157323#issuecomment-1025011166
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64

```
builder for '/nix/store/2dnvr78gl6db5ibyf7syhsh2l8xanf64-python3.8-mat2-0.12.2.drv' failed with exit code 1; last 10 log lines:
  ----------------------------------------------------------------------
  Traceback (most recent call last):
    File "/build/source/tests/test_libmat2.py", line 519, in test_all_parametred
      self.assertIn(k, case['expected_meta'])
  AssertionError: 'TransparentColor' not found in {}

  ----------------------------------------------------------------------
  Ran 120 tests in 121.567s

  FAILED (failures=1)
```

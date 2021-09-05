From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.05] python3Packages.pillow: 8.3.1 -> 8.3.2
Date: Sun, 05 Sep 2021 16:54:35 +0000
Message-ID: <136770.c913189456@nixpkgs.nixlore.dev>
In-Reply-To: <136770@nixpkgs.nixlore.dev>
References: <136770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136770#issuecomment-913189456
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me nixos x86_64:

```
builder for '/nix/store/wwv1g3j8zyp9ivr3cisqzybhgzwf4wkn-python3.8-Pillow-8.3.2.drv' failed with exit code 1; last 10 log lines:
  SKIPPED [3] Tests/test_tiff_crashes.py:49: test image not found
  XFAIL Tests/test_decompression_bomb.py::TestDecompressionBomb::test_exception_ico
    different exception
  XFAIL Tests/test_image_resample.py::TestCoreResampleAlphaCorrect::test_levels_rgba
    Current implementation isn't precise enough
  XFAIL Tests/test_image_resample.py::TestCoreResampleAlphaCorrect::test_levels_la
    Current implementation isn't precise enough
  XPASS Tests/test_file_palm.py::test_p_mode Palm P image is wrong
  FAILED Tests/test_pyroma.py::test_pyroma - AssertionError: assert (9, ['Some ...
  = 1 failed, 2483 passed, 152 skipped, 3 xfailed, 1 xpassed, 14 warnings in 59.75s =
```

digging...

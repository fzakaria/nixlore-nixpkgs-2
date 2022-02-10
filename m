From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qpdf: 10.4.0 -> 10.6.2
Date: Thu, 10 Feb 2022 20:12:12 +0000
Message-ID: <158961.c1035448850@nixpkgs.nixlore.dev>
In-Reply-To: <158961@nixpkgs.nixlore.dev>
References: <158961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158961#issuecomment-1035448850
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:

```
builder for '/nix/store/848mbsnk1ghxwwi2b5s81h75qzzz1abf-python3.9-pikepdf-4.4.1.drv' failed with exit code 1; last 10 log lines:
  tests/test_pages.py:220
  tests/test_pages.py:220
    /build/source/tests/test_pages.py:220: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/mark.html
      @pytest.mark.timeout(1)
  
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  FAILED tests/test_codec.py::test_codec_involution - AssertionError: assert b'...
  FAILED tests/test_object.py::test_unicode_involution - AssertionError: assert...
  ======= 2 failed, 499 passed, 9 skipped, 1 xfailed, 4 warnings in 18.68s =======
```

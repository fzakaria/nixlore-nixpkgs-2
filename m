From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhwy: 1.0.4 -> 1.0.5
Date: Fri, 21 Jul 2023 06:36:00 +0000
Message-ID: <244577.c1645055979@nixpkgs.nixlore.dev>
In-Reply-To: <244577@nixpkgs.nixlore.dev>
References: <244577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244577#issuecomment-1645055979
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsi686Linux.libhwy` fails 2 tests for problematic precision:

```
The following tests FAILED:
        830 - HwyMathTestGroup/HwyMathTest.TestAllAtanh/EMU128  # GetParam() = 2305843009213693952 (Subprocess aborted)
        854 - HwyMathTestGroup/HwyMathTest.TestAllLog1p/EMU128  # GetParam() = 2305843009213693952 (Subprocess aborted)
```

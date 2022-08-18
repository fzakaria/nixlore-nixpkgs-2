From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manim: 0.16.0 -> 0.16.0.post0
Date: Thu, 18 Aug 2022 17:26:51 +0000
Message-ID: <182781.c1219748230@nixpkgs.nixlore.dev>
In-Reply-To: <182781@nixpkgs.nixlore.dev>
References: <182781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182781#issuecomment-1219748230
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current nixpkgs-review:

Result of `nixpkgs-review pr 182781` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- manim

Problems are: 2 failing tests->
```
error: builder for '/nix/store/l15gwx0n1fd2qqyy94pcgxmsdmwyhgbh-manim-0.16.0.post0.drv' failed with exit code 1;
       last 10 log lines:
       > E           Max absolute difference: 255
       > E           Max relative difference: 2.42857143
       >
       > manim/utils/testing/_frames_testers.py:42: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/test_graphical_units/test_mobjects.py::test_PointCloudDot
       > FAILED tests/test_graphical_units/test_threed.py::test_Torus
       > == 2 failed, 541 passed, 1 skipped, 5 xfailed, 1 xpassed in 304.38s (0:05:04) ==
       > Manim Community v0.16.0.post0
       >
       For full logs, run 'nix log /nix/store/l15gwx0n1fd2qqyy94pcgxmsdmwyhgbh-manim-0.16.0.post0.drv'.
error: 1 dependencies of derivation '/nix/store/cds0szbb6wkwn5w3j01abq06p1j7kysp-review-shell.drv' failed to build
```
which will be ignored after https://github.com/NixOS/nixpkgs/pull/187315 is merged.

From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] powerline-mem-segment: init at 2.4.1
Date: Sat, 22 May 2021 06:16:35 +0000
Message-ID: <123978.c846358123@nixpkgs.nixlore.dev>
In-Reply-To: <123978@nixpkgs.nixlore.dev>
References: <123978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123978#issuecomment-846358123
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123978` at 3cbcc4e0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.powerlineMemSegment
- python39Packages.powerlineMemSegment

  2 suggestions:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/python-modules/powerline-mem-segment/default.nix:20:16:
```
   |
20 |     homepage = https://github.com/mKaloer/powerline_mem_segment;
   |                ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/powerline-mem-segment/default.nix:19:0:
```
   |
19 |     description = "Segment for Powerline showing the current memory usage in percent or absolute values.";
   | ^
```
--------

Result of `nixpkgs-review pr 123978` at 3cbcc4e0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.powerlineMemSegment
- python39Packages.powerlineMemSegment

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/powerline-mem-segment/default.nix:19:0:
```
   |
19 |     description = "Segment for Powerline showing the current memory usage in percent or absolute values.";
   | ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/development/python-modules/powerline-mem-segment/default.nix:20:16:
```
   |
20 |     homepage = https://github.com/mKaloer/powerline_mem_segment;
   |                ^
```

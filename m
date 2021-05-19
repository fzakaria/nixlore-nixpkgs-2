From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.hypercorn: init at 0.11.2
Date: Wed, 19 May 2021 16:06:27 +0000
Message-ID: <123697.c844248779@nixpkgs.nixlore.dev>
In-Reply-To: <123697@nixpkgs.nixlore.dev>
References: <123697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123697#issuecomment-844248779
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123697` at 028fb6f6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.hypercorn
- python39Packages.hypercorn

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/hypercorn/default.nix:30:3:
```
   |
30 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 123697` at 028fb6f6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.hypercorn
- python39Packages.hypercorn
- tests.trivial

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/hypercorn/default.nix:30:3:
```
   |
30 |   meta = with lib; {
   |   ^
```

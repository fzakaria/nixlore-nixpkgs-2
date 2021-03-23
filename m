From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.forbiddenfruit: unbreak
Date: Tue, 23 Mar 2021 20:32:07 +0000
Message-ID: <117400.c805231524@nixpkgs.nixlore.dev>
In-Reply-To: <117400@nixpkgs.nixlore.dev>
References: <117400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117400#issuecomment-805231524
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117400` at 67da0f45 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.forbiddenfruit
- python39Packages.forbiddenfruit

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/forbiddenfruit/default.nix:31:3:
```
   |
31 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/forbiddenfruit/default.nix:5:3:
```
  |
5 | , pytestCheckHook
  |   ^
```
--------

Result of `nixpkgs-review pr 117400` at 67da0f45 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.forbiddenfruit
- python39Packages.forbiddenfruit

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/forbiddenfruit/default.nix:31:3:
```
   |
31 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/forbiddenfruit/default.nix:5:3:
```
  |
5 | , pytestCheckHook
  |   ^
```

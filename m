From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon-archive: init at 1.3.1
Date: Sat, 13 Mar 2021 12:10:13 +0000
Message-ID: <116181.c798260409@nixpkgs.nixlore.dev>
In-Reply-To: <116181@nixpkgs.nixlore.dev>
References: <116181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116181#issuecomment-798260409
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116181` at 2d15426a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- mastodon-archive <https://gist.github.com/7ab3132fce8046f3d44367fa36df8d27>
- python38Packages.blurhash <https://gist.github.com/1e396f47d0978215a08683883f0ba3ea>
- python38Packages.mastodon <https://gist.github.com/5b3e6453c7868bdfbc4e1d2650f7ee70>
- python39Packages.blurhash <https://gist.github.com/6b6179d8be614e3fd8d3322bc5a3a893>
- python39Packages.mastodon <https://gist.github.com/3d02800b7a88ef274a68b491d5af428a>

  5 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/development/python-modules/mastodon/default.nix:37:3:
```
   |
37 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/blurhash/default.nix:27:5:
```
   |
27 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/mastodon/default.nix:39:5:
```
   |
39 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/blurhash/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/mastodon/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```

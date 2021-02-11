From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: updates
Date: Thu, 11 Feb 2021 19:53:59 +0000
Message-ID: <112809.c777749499@nixpkgs.nixlore.dev>
In-Reply-To: <112809@nixpkgs.nixlore.dev>
References: <112809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112809#issuecomment-777749499
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112809` at eb65cec6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- jetbrains.clion <https://gist.github.com/9d7f65485496aa48359c7dd60e304deb>
- jetbrains.datagrip <https://gist.github.com/d172e6bad9388cbf94919893778732b2>
- jetbrains.goland <https://gist.github.com/5dd986c00c575b8223464f9aec05d6ee>
- jetbrains.mps <https://gist.github.com/13ae5f78d57dc012c388be9334e6d912>
- jetbrains.phpstorm <https://gist.github.com/091fc7ecd4fe85ccdc8267653fe92236>
- jetbrains.pycharm-community <https://gist.github.com/8e055dae42a4ec485a1e43be9e7059b8>
- jetbrains.pycharm-professional <https://gist.github.com/acef5657904454ba8dbf41499288701b>
- jetbrains.ruby-mine <https://gist.github.com/b4921f25c70bc375f7b35c365c778ff6>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/jetbrains/default.nix:197:9:
```
    |
197 |         maintainers = with maintainers; [ ];
    |         ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/jetbrains/default.nix:94:9:
```
   |
94 |         maintainers = with maintainers; [ ];
   |         ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/applications/editors/jetbrains/default.nix:147:20:
```
    |
147 |         homepage = https://www.jetbrains.com/mps/;
    |                    ^
```

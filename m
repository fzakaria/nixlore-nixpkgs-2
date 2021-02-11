From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: updates
Date: Thu, 11 Feb 2021 19:56:27 +0000
Message-ID: <112809.c777750866@nixpkgs.nixlore.dev>
In-Reply-To: <112809@nixpkgs.nixlore.dev>
References: <112809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112809#issuecomment-777750866
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112809` at eb65cec6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- jetbrains.pycharm-professional <https://gist.github.com/81c9f5ff409d0a5fbb5f9aa84cbe9281>
- jetbrains.ruby-mine <https://gist.github.com/426f23c4ea499f0646f40827f0b1a54a>

  6 packages built:

- jetbrains.clion <https://gist.github.com/8ea68a59e057b850151674cc36ec62ef>
- jetbrains.datagrip <https://gist.github.com/72e9189e71a58ec2277c5a8198ce53d3>
- jetbrains.goland <https://gist.github.com/798469d2daf88adb271d6f5cbbb2053e>
- jetbrains.mps <https://gist.github.com/12aef38c7adcb7a5820c6f3e3fc06b41>
- jetbrains.phpstorm <https://gist.github.com/62f84c80ca4c6e81104bc243106b7940>
- jetbrains.pycharm-community <https://gist.github.com/191865d86826a31cbfd31731418e815f>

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

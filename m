From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk-icedtea-web: 1.8.5 -> 1.8.6
Date: Sun, 28 Feb 2021 07:59:53 +0000
Message-ID: <114619.c787413222@nixpkgs.nixlore.dev>
In-Reply-To: <114619@nixpkgs.nixlore.dev>
References: <114619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114619#issuecomment-787413222
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114619` at 627f2b5b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- adoptopenjdk-icedtea-web <https://gist.github.com/caef5346673b73a5890453486cf5b452>

  3 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/development/compilers/adoptopenjdk-icedtea-web/default.nix:53:3:
```
   |
53 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/adoptopenjdk-icedtea-web/default.nix:53:3:
```
   |
53 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/compilers/adoptopenjdk-icedtea-web/default.nix:22:15:
```
   |
22 |   patches = [ ./patches/0001-make-cargo-work-with-nix-build-on-linux.patch ];
   |               ^
```

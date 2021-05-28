From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk-icedtea-web: 1.8.6 -> 1.8.7
Date: Fri, 28 May 2021 01:10:06 +0000
Message-ID: <124711.c850041377@nixpkgs.nixlore.dev>
In-Reply-To: <124711@nixpkgs.nixlore.dev>
References: <124711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124711#issuecomment-850041377
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124711` at bb544b10 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- adoptopenjdk-icedtea-web

  4 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

zip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/adoptopenjdk-icedtea-web/default.nix:16:3:
```
   |
16 |   buildInputs = [ cargo rustc glib xulrunner zip npapi_sdk ];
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

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/adoptopenjdk-icedtea-web/default.nix:22:15:
```
   |
22 |   patches = [ ./patches/0001-make-cargo-work-with-nix-build-on-linux.patch ];
   |               ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/compilers/adoptopenjdk-icedtea-web/default.nix:53:3:
```
   |
53 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 124711` at bb544b10 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- adoptopenjdk-icedtea-web

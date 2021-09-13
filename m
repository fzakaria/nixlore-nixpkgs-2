From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auditbeat{,6,7}: add
Date: Mon, 13 Sep 2021 16:40:09 +0000
Message-ID: <137661.c918373977@nixpkgs.nixlore.dev>
In-Reply-To: <137661@nixpkgs.nixlore.dev>
References: <137661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137661#issuecomment-918373977
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137661` at ce54e4d5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- auditbeat <https://gist.github.com/37dc533c4b744f01bff1b44e359c2d4a> (auditbeat6)

  1 package built successfully:

- auditbeat7

  4 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/go-modules/generic/default.nix:265:5:
```
    |
265 |     meta = {
    |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/misc/logging/beats/6.x.nix:4:7:
```
  |
4 |       name = "${package}-${version}";
  |       ^
```
Near pkgs/misc/logging/beats/6.x.nix:5:7:
```
  |
5 |       version = elk6Version;
  |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/go-packages/generic/default.nix:257:5:
```
    |
257 |     meta = {
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/go-packages/generic/default.nix:257:5:
```
    |
257 |     meta = {
    |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137661` at ce54e4d5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- auditbeat <https://gist.github.com/e6fc0bcd9577d57f3872e7dda39dc025> (auditbeat6)

  1 package built successfully:

- auditbeat7

  4 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/go-modules/generic/default.nix:265:5:
```
    |
265 |     meta = {
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/go-packages/generic/default.nix:257:5:
```
    |
257 |     meta = {
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/go-packages/generic/default.nix:257:5:
```
    |
257 |     meta = {
    |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/misc/logging/beats/6.x.nix:4:7:
```
  |
4 |       name = "${package}-${version}";
  |       ^
```
Near pkgs/misc/logging/beats/6.x.nix:5:7:
```
  |
5 |       version = elk6Version;
  |       ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

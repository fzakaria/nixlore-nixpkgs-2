From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] es *beat6: Fix build on aarch64
Date: Thu, 23 Sep 2021 17:04:36 +0000
Message-ID: <139194.c925996298@nixpkgs.nixlore.dev>
In-Reply-To: <139194@nixpkgs.nixlore.dev>
References: <139194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139194#issuecomment-925996298
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139194` at 68a8d864 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- packetbeat <https://gist.github.com/6001976148f30291cd2cce595eccd994> (packetbeat6)

  4 packages built successfully:

- filebeat (filebeat6)
- heartbeat (heartbeat6)
- journalbeat (journalbeat6)
- metricbeat (metricbeat6)

  3 suggestions:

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
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/go-packages/generic/default.nix:257:5:
```
    |
257 |     meta = {
    |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139194` at 68a8d864 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- packetbeat <https://gist.github.com/4f146e42f959dd8c50f905137c13d7f0> (packetbeat6)

  4 packages built successfully:

- filebeat (filebeat6)
- heartbeat (heartbeat6)
- journalbeat (journalbeat6)
- metricbeat (metricbeat6)

  3 suggestions:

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
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/go-packages/generic/default.nix:257:5:
```
    |
257 |     meta = {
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
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

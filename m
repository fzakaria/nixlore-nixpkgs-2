From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: 3.30.0 -> 3.31.0
Date: Tue, 06 Jul 2021 11:38:11 +0000
Message-ID: <129429.c874686394@nixpkgs.nixlore.dev>
In-Reply-To: <129429@nixpkgs.nixlore.dev>
References: <129429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129429#issuecomment-874686394
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129429` at e1233e7a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- buildkite-agent (buildkite-agent3)

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'bootstrap/shell/shell.go'
Near pkgs/development/tools/continuous-integration/buildkite-agent/default.nix:39:0:
```
   |
39 |     description = "Build runner for buildkite.com";
   | ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/tools/continuous-integration/buildkite-agent/default.nix:5:3:
```
  |
5 |   name = "buildkite-agent-${version}";
  |   ^
```
Near pkgs/development/tools/continuous-integration/buildkite-agent/default.nix:6:3:
```
  |
6 |   version = "3.31.0";
  |   ^
```
--------

Result of `nixpkgs-review pr 129429` at e1233e7a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- buildkite-agent (buildkite-agent3)

  2 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/tools/continuous-integration/buildkite-agent/default.nix:5:3:
```
  |
5 |   name = "buildkite-agent-${version}";
  |   ^
```
Near pkgs/development/tools/continuous-integration/buildkite-agent/default.nix:6:3:
```
  |
6 |   version = "3.31.0";
  |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'bootstrap/shell/shell.go'
Near pkgs/development/tools/continuous-integration/buildkite-agent/default.nix:39:0:
```
   |
39 |     description = "Build runner for buildkite.com";
   | ^
```

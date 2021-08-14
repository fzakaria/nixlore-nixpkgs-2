From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gocd-server, gocd-agent: 19.3.0-8959 -> 21.2.0-12498
Date: Sat, 14 Aug 2021 14:11:22 +0000
Message-ID: <133901.c898899458@nixpkgs.nixlore.dev>
In-Reply-To: <133901@nixpkgs.nixlore.dev>
References: <133901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133901#issuecomment-898899458
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133901` at 0f6e63a5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- gocd-agent
- gocd-server
- nixos-install-tools

  2 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/tools/continuous-integration/gocd-agent/default.nix:4:3:
```
  |
4 |   name = "gocd-agent-${version}-${rev}";
  |   ^
```
Near pkgs/development/tools/continuous-integration/gocd-agent/default.nix:5:3:
```
  |
5 |   version = "21.2.0";
  |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/tools/continuous-integration/gocd-server/default.nix:4:3:
```
  |
4 |   name = "gocd-server-${version}-${rev}";
  |   ^
```
Near pkgs/development/tools/continuous-integration/gocd-server/default.nix:5:3:
```
  |
5 |   version = "21.2.0";
  |   ^
```
--------

Result of `nixpkgs-review pr 133901` at 0f6e63a5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- nixos-install-tools

  2 packages built successfully:

- gocd-agent
- gocd-server

  2 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/tools/continuous-integration/gocd-agent/default.nix:4:3:
```
  |
4 |   name = "gocd-agent-${version}-${rev}";
  |   ^
```
Near pkgs/development/tools/continuous-integration/gocd-agent/default.nix:5:3:
```
  |
5 |   version = "21.2.0";
  |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/tools/continuous-integration/gocd-server/default.nix:4:3:
```
  |
4 |   name = "gocd-server-${version}-${rev}";
  |   ^
```
Near pkgs/development/tools/continuous-integration/gocd-server/default.nix:5:3:
```
  |
5 |   version = "21.2.0";
  |   ^
```

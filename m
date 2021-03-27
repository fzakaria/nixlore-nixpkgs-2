From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alertmanager-irc-relay: init at 0.3.0
Date: Sat, 27 Mar 2021 07:29:29 +0000
Message-ID: <117759.c808679329@nixpkgs.nixlore.dev>
In-Reply-To: <117759@nixpkgs.nixlore.dev>
References: <117759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117759#issuecomment-808679329
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117759` at 036f61fc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- alertmanager-irc-relay

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/servers/monitoring/alertmanager-irc-relay/default.nix:1:8:
```
  |
1 | { lib, stdenv, buildGoModule, fetchFromGitHub }:
  |        ^
```
--------

Result of `nixpkgs-review pr 117759` at 036f61fc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- alertmanager-irc-relay

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/servers/monitoring/alertmanager-irc-relay/default.nix:1:8:
```
  |
1 | { lib, stdenv, buildGoModule, fetchFromGitHub }:
  |        ^
```

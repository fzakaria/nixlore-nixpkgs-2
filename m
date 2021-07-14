From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] prometheus-v2ray-exporter: init at 0.6.0
Date: Wed, 14 Jul 2021 03:47:58 +0000
Message-ID: <130149.c879563182@nixpkgs.nixlore.dev>
In-Reply-To: <130149@nixpkgs.nixlore.dev>
References: <130149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130149#issuecomment-879563182
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130149` at 29d37c52 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- nixos-install-tools
- prometheus-v2ray-exporter

  2 suggestions:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/servers/monitoring/prometheus/v2ray-exporter.nix:1:8:
```
  |
1 | { lib, stdenv, buildGoModule, fetchFromGitHub, nixosTests }:
  |        ^
```
- warning: unused-argument

Unused argument: `nixosTests`.
Near pkgs/servers/monitoring/prometheus/v2ray-exporter.nix:1:48:
```
  |
1 | { lib, stdenv, buildGoModule, fetchFromGitHub, nixosTests }:
  |                                                ^
```
--------

Result of `nixpkgs-review pr 130149` at 29d37c52 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- nixos-install-tools
- prometheus-v2ray-exporter

  2 suggestions:

- warning: unused-argument

Unused argument: `nixosTests`.
Near pkgs/servers/monitoring/prometheus/v2ray-exporter.nix:1:48:
```
  |
1 | { lib, stdenv, buildGoModule, fetchFromGitHub, nixosTests }:
  |                                                ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/servers/monitoring/prometheus/v2ray-exporter.nix:1:8:
```
  |
1 | { lib, stdenv, buildGoModule, fetchFromGitHub, nixosTests }:
  |        ^
```

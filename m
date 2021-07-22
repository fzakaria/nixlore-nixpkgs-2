From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prometheus disable tests
Date: Thu, 22 Jul 2021 13:51:20 +0000
Message-ID: <131031.c884929154@nixpkgs.nixlore.dev>
In-Reply-To: <131031@nixpkgs.nixlore.dev>
References: <131031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131031#issuecomment-884929154
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131031` at 4d48abce run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- prometheus

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/monitoring/prometheus/default.nix:8:3:
```
  |
8 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/servers/monitoring/prometheus/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
--------

Result of `nixpkgs-review pr 131031` at 4d48abce run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- prometheus

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/monitoring/prometheus/default.nix:8:3:
```
  |
8 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/servers/monitoring/prometheus/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```

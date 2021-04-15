From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searx: 0.18.0 -> 1.0.0
Date: Thu, 15 Apr 2021 14:17:21 +0000
Message-ID: <119529.c820457180@nixpkgs.nixlore.dev>
In-Reply-To: <119529@nixpkgs.nixlore.dev>
References: <119529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119529#issuecomment-820457180
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119529` at 7053c71d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- searx

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/web-apps/searx/default.nix:1:63:
```
  |
1 | { lib, nixosTests, python3, python3Packages, fetchFromGitHub, fetchpatch }:
  |                                                               ^
```
--------

Result of `nixpkgs-review pr 119529` at 7053c71d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- searx

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/web-apps/searx/default.nix:1:63:
```
  |
1 | { lib, nixosTests, python3, python3Packages, fetchFromGitHub, fetchpatch }:
  |                                                               ^
```

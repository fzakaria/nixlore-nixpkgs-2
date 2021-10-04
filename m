From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] searxng: init at 1.0.0
Date: Mon, 04 Oct 2021 10:45:11 +0000
Message-ID: <140461.c933362531@nixpkgs.nixlore.dev>
In-Reply-To: <140461@nixpkgs.nixlore.dev>
References: <140461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140461#issuecomment-933362531
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140461` at 4e5674fd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- searxng

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/web-apps/searxng/default.nix:1:63:
```
  |
1 | { lib, nixosTests, python3, python3Packages, fetchFromGitHub, fetchpatch }:
  |                                                               ^
```
- warning: unused-argument

Unused argument: `nixosTests`.
Near pkgs/servers/web-apps/searxng/default.nix:1:8:
```
  |
1 | { lib, nixosTests, python3, python3Packages, fetchFromGitHub, fetchpatch }:
  |        ^
```
--------

Result of `nixpkgs-review pr 140461` at 4e5674fd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- searxng

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/web-apps/searxng/default.nix:1:63:
```
  |
1 | { lib, nixosTests, python3, python3Packages, fetchFromGitHub, fetchpatch }:
  |                                                               ^
```
- warning: unused-argument

Unused argument: `nixosTests`.
Near pkgs/servers/web-apps/searxng/default.nix:1:8:
```
  |
1 | { lib, nixosTests, python3, python3Packages, fetchFromGitHub, fetchpatch }:
  |        ^
```

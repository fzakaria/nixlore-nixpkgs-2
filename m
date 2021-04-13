From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terraform-providers.keycloak: 1.20.0 -> 3.0.0
Date: Tue, 13 Apr 2021 10:29:16 +0000
Message-ID: <119314.c818630478@nixpkgs.nixlore.dev>
In-Reply-To: <119314@nixpkgs.nixlore.dev>
References: <119314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119314#issuecomment-818630478
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119314` at 1c5c091f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- terraform-full
- terraform-providers.keycloak

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/go-modules/generic/default.nix:236:5:
```
    |
236 |     meta = {
    |     ^
```
- warning: unused-argument

Unused argument: `runtimeShell`.
Near pkgs/applications/networking/cluster/terraform-providers/default.nix:6:3:
```
  |
6 | , runtimeShell
  |   ^
```
--------

Result of `nixpkgs-review pr 119314` at 1c5c091f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- terraform-full
- terraform-providers.keycloak

  2 suggestions:

- warning: unused-argument

Unused argument: `runtimeShell`.
Near pkgs/applications/networking/cluster/terraform-providers/default.nix:6:3:
```
  |
6 | , runtimeShell
  |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/go-modules/generic/default.nix:236:5:
```
    |
236 |     meta = {
    |     ^
```

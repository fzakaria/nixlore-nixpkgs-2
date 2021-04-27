From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 3.0.0 -> 4.0.0
Date: Tue, 27 Apr 2021 12:45:12 +0000
Message-ID: <120854.c827577894@nixpkgs.nixlore.dev>
In-Reply-To: <120854@nixpkgs.nixlore.dev>
References: <120854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120854#issuecomment-827577894
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120854` at 45e32377 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.google-cloud-bigquery

  3 packages skipped due to time constraints:

- python39Packages.datasets
- python39Packages.intake
- python39Packages.pyarrow

  6 packages built successfully:

- arrow-cpp
- python38Packages.datasets
- python38Packages.google-cloud-bigquery
- python38Packages.intake
- python38Packages.pyarrow
- xsimd

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/arrow-cpp/default.nix:1:43:
```
  |
1 | { stdenv, lib, fetchurl, fetchFromGitHub, fetchpatch, fixDarwinDylibNames
  |                                           ^
```
--------

Result of `nixpkgs-review pr 120854` at 45e32377 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.google-cloud-bigquery

  3 packages skipped due to time constraints:

- python39Packages.datasets
- python39Packages.intake
- python39Packages.pyarrow

  6 packages built successfully:

- arrow-cpp
- python38Packages.datasets
- python38Packages.google-cloud-bigquery
- python38Packages.intake
- python38Packages.pyarrow
- xsimd

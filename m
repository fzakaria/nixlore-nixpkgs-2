From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monotone: 1.1 -> 1.1-unstable-2021-05-01 to move from insecure botan 1
Date: Sat, 08 May 2021 22:45:03 +0000
Message-ID: <122251.c835554093@nixpkgs.nixlore.dev>
In-Reply-To: <122251@nixpkgs.nixlore.dev>
References: <122251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122251#issuecomment-835554093
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122251` at eaf94c91 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- monotone

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/version-management/monotone/default.nix:61:5:
```
   |
61 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/applications/version-management/monotone/default.nix:1:16:
```
  |
1 | { lib, stdenv, fetchurl, fetchFromGitHub, boost, zlib, botan2, libidn
  |                ^
```
--------

Result of `nixpkgs-review pr 122251` at eaf94c91 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- monotone

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] habitat: 0.90.6 -> 1.6.614
Date: Thu, 01 Dec 2022 01:20:48 +0000
Message-ID: <203070.rc1036601870@nixpkgs.nixlore.dev>
In-Reply-To: <203070.patch.6cf3af1e5e6b@nixpkgs.nixlore.dev>
References: <203070@nixpkgs.nixlore.dev> <203070.patch.6cf3af1e5e6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203070#discussion_r1036601870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/habitat/default.nix b/pkgs/applications/networking/cluster/habitat/default.nix
> @@ -1,38 +1,57 @@
> -{ lib, fetchFromGitHub, rustPlatform, pkg-config
> -, libsodium, libarchive, openssl, zeromq }:
> +{ lib

```suggestion
{ lib
, stdenv
```

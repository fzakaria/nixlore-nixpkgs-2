From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libva: 2.9.1 -> 2.10.0
Date: Thu, 03 Dec 2020 23:17:42 +0000
Message-ID: <105823.rc535717115@nixpkgs.nixlore.dev>
In-Reply-To: <105823.patch.1e8d29727085@nixpkgs.nixlore.dev>
References: <105823@nixpkgs.nixlore.dev> <105823.patch.1e8d29727085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105823#discussion_r535717115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
> @@ -7,13 +7,13 @@
>  
>  stdenv.mkDerivation rec {
>    name = "libva-${lib.optionalString minimal "minimal-"}${version}";
> -  version = "2.9.1"; # Also update the hash for libva-utils!
> +  version = "2.10.0"; # Also update the hash for libva-utils!

Please update the has for liva-utils.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update win-spice / win-virtio
Date: Thu, 29 Jul 2021 08:17:44 +0000
Message-ID: <131865.rc678930370@nixpkgs.nixlore.dev>
In-Reply-To: <131865.patch.a68cec5ef28e@nixpkgs.nixlore.dev>
References: <131865@nixpkgs.nixlore.dev> <131865.patch.a68cec5ef28e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131865#discussion_r678930370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/driver/win-virtio/default.nix b/pkgs/applications/virtualization/driver/win-virtio/default.nix
> @@ -1,18 +1,20 @@
>  { lib, stdenv, fetchurl, p7zip }:
>  stdenv.mkDerivation rec {
>    pname = "win-virtio";
> -  version = "0.1.141-1";
> +  version = "0.1.196-1";
>  
>    phases = [ "buildPhase" "installPhase" ];

phases should not be overwriten.

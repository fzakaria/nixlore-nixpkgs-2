From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Strongswan
Date: Thu, 11 Nov 2021 12:47:49 +0000
Message-ID: <93713.rc747471034@nixpkgs.nixlore.dev>
In-Reply-To: <93713.patch.3c0f84199224@nixpkgs.nixlore.dev>
References: <93713@nixpkgs.nixlore.dev> <93713.patch.3c0f84199224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93713#discussion_r747471034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/strongswan/default.nix b/pkgs/tools/networking/strongswan/default.nix
> @@ -17,15 +17,16 @@ with lib;
> 
>  stdenv.mkDerivation rec {
>    pname = "strongswan";
> -  version = "5.8.1"; # Make sure to also update <nixpkgs/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix> when upgrading!
> +  version = "master"; # Make sure to also update <nixpkgs/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix> when upgrading!

Please use the unstable-XXXX-XX-XX format.

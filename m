From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strongswan: 5.9.4 -> 5.9.5
Date: Mon, 24 Jan 2022 17:52:56 +0000
Message-ID: <156567.rc791011814@nixpkgs.nixlore.dev>
In-Reply-To: <156567.patch.6c76d36a3b6a@nixpkgs.nixlore.dev>
References: <156567@nixpkgs.nixlore.dev> <156567.patch.6c76d36a3b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156567#discussion_r791011814
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/strongswan/default.nix b/pkgs/tools/networking/strongswan/default.nix
> @@ -17,13 +17,13 @@ with lib;
> 
>  stdenv.mkDerivation rec {
>    pname = "strongswan";
> -  version = "5.9.4"; # Make sure to also update <nixpkgs/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix> when upgrading!
> +  version = "5.9.5"; # Make sure to also update <nixpkgs/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix> when upgrading!

No changes to swanctl.opt!

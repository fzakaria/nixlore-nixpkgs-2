From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prowlarr: add package and datadir options
Date: Sun, 12 Feb 2023 01:06:00 +0000
Message-ID: <215817.rc1103717843@nixpkgs.nixlore.dev>
In-Reply-To: <215817.patch.fed4f2534b56@nixpkgs.nixlore.dev>
References: <215817@nixpkgs.nixlore.dev> <215817.patch.fed4f2534b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215817#discussion_r1103717843
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
> @@ -11,11 +11,26 @@ in
>      services.prowlarr = {
>        enable = mkEnableOption (lib.mdDoc "Prowlarr");
>  
> +      dataDir = mkOption {
> +        type = types.str;
> +        default = "/var/lib/prowlarr/.config/Prowlarr";

Why is this different from the original default (/var/lib/prowlarr)

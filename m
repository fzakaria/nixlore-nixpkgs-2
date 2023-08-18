From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duplicati: add package option
Date: Fri, 18 Aug 2023 21:45:41 +0000
Message-ID: <249941.rc1298885689@nixpkgs.nixlore.dev>
In-Reply-To: <249941.patch.42f0af4abea7@nixpkgs.nixlore.dev>
References: <249941@nixpkgs.nixlore.dev> <249941.patch.42f0af4abea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249941#discussion_r1298885689
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicati.nix b/nixos/modules/services/backup/duplicati.nix
> @@ -10,6 +10,15 @@ in
>      services.duplicati = {
>        enable = mkEnableOption (lib.mdDoc "Duplicati");
>  
> +      package = mkOption {

`package` option can be simplified like this: https://github.com/NixOS/nixpkgs/blob/6bdf417578919d9d1ce7592b6cf5afa0a8237500/nixos/modules/services/x11/picom.nix#L64

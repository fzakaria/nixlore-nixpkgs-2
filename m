From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnap: add package option
Date: Thu, 20 Jul 2023 15:06:33 +0000
Message-ID: <244467.rc1269601496@nixpkgs.nixlore.dev>
In-Reply-To: <244467.patch.a936b9edec45@nixpkgs.nixlore.dev>
References: <244467@nixpkgs.nixlore.dev> <244467.patch.a936b9edec45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244467#discussion_r1269601496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tarsnap.nix b/nixos/modules/services/backup/tarsnap.nix
> @@ -32,6 +32,13 @@ in
>      services.tarsnap = {
>        enable = mkEnableOption (lib.mdDoc "periodic tarsnap backups");
>  
> +      package = mkOption {

Please use mkPackageOption

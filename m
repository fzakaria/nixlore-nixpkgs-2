From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Thu, 08 Jun 2023 01:04:53 +0000
Message-ID: <236295.rc1222335019@nixpkgs.nixlore.dev>
In-Reply-To: <236295.patch.a3527512d7a9@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev> <236295.patch.a3527512d7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#discussion_r1222335019
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -26,7 +40,15 @@ in
>  
>      caddy.enable = mkEnableOption (lib.mdDoc "exposing lemmy with the caddy reverse proxy");
>  
> -    database.createLocally = mkEnableOption (lib.mdDoc "creation of database on the instance");
> +    database = {
> +      createLocally = mkEnableOption (lib.mdDoc "creation of database on the instance");

Are we using this createlocally anywhere ? (Im on my phone, so i might have missed something)

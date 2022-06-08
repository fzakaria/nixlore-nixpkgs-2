From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/resolved.nix: Add services.resolved.dnsovertls
Date: Wed, 08 Jun 2022 21:17:17 +0000
Message-ID: <176922.rc892875218@nixpkgs.nixlore.dev>
In-Reply-To: <176922.rc892615691@nixpkgs.nixlore.dev>
References: <176922@nixpkgs.nixlore.dev> <176922.rc892615691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176922#discussion_r892875218
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -119,6 +119,48 @@ in
>        '';
>      };
>  
> +    services.resolved.dnsovertls = mkOption {

I changed it

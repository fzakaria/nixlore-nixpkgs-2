From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tahoe: support all storage config with a freeform module
Date: Thu, 31 Mar 2022 17:59:17 +0000
Message-ID: <166601.rc839883083@nixpkgs.nixlore.dev>
In-Reply-To: <166601.patch.b92629cc6cd1@nixpkgs.nixlore.dev>
References: <166601@nixpkgs.nixlore.dev> <166601.patch.b92629cc6cd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166601#discussion_r839883083
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/tahoe.nix b/nixos/modules/services/network-filesystems/tahoe.nix
> @@ -33,8 +36,8 @@ in
>                '';
>              };
>              package = mkOption {
> -              default = pkgs.tahoelafs;
> -              defaultText = literalExpression "pkgs.tahoelafs";
> +              default = pkgs.tahoe-lafs;
> +              defaultText = literalExpression "pkgs.tahoe-lafs";

The old name was removed at some point.

From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gotosocial: init
Date: Tue, 23 May 2023 06:41:24 +0000
Message-ID: <232862.rc1201612231@nixpkgs.nixlore.dev>
In-Reply-To: <232862.rc1200944040@nixpkgs.nixlore.dev>
References: <232862@nixpkgs.nixlore.dev> <232862.rc1200944040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232862#discussion_r1201612231
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gotosocial.nix b/nixos/modules/services/web-apps/gotosocial.nix
> @@ -0,0 +1,176 @@
> [...]
> +    package = lib.mkPackageOptionMD pkgs "gotosocial" { };
> +
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = lib.mdDoc ''
> +        Open the configured port in the firewall.
> +        We highly reccommend using a reverse proxy instead.

Updated, thanks!

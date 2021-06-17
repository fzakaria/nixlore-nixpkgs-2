From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xdg-desktop-portal-wlr: 0.3.0 -> 0.4.0 and module
Date: Thu, 17 Jun 2021 08:32:21 +0000
Message-ID: <127085.rc653347938@nixpkgs.nixlore.dev>
In-Reply-To: <127085.rc652868878@nixpkgs.nixlore.dev>
References: <127085@nixpkgs.nixlore.dev> <127085.rc652868878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127085#discussion_r653347938
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portals/wlr.nix b/nixos/modules/config/xdg/portals/wlr.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +      This will add the <package>xdg-desktop-portal-wlr</package> package into
> +      the <option>xdg.portal.extraPortals</option> option, and provide the
> +      configuration file
> +    '';
> +
> +    package = mkOption {
> +      description = "Package containing the wlr desktop portal";

I can't think of one, so I'll remove it

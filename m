From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lxqt: add a module for the lxqt portal
Date: Tue, 12 Jul 2022 18:19:54 +0000
Message-ID: <180992.rc919277175@nixpkgs.nixlore.dev>
In-Reply-To: <180992.patch.7e30ebb2c2b9@nixpkgs.nixlore.dev>
References: <180992@nixpkgs.nixlore.dev> <180992.patch.7e30ebb2c2b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180992#discussion_r919277175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portals/lxqt.nix b/nixos/modules/config/xdg/portals/lxqt.nix
> @@ -0,0 +1,50 @@
> [...]
> +      <option>xdg.portal.extraPortals</option> option.
> +    '';
> +
> +    styles = mkOption {
> +      description = ''
> +        Extra Qt styles that will be available to the
> +        <package>lxqt.xdg-desktop-portal-lxqt</package>.
> +      '';

Normally we order it like this except that description is last.

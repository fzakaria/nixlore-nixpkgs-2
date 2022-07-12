From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lxqt: add a module for the lxqt portal
Date: Tue, 12 Jul 2022 20:07:01 +0000
Message-ID: <180992.rc919379959@nixpkgs.nixlore.dev>
In-Reply-To: <180992.rc919276874@nixpkgs.nixlore.dev>
References: <180992@nixpkgs.nixlore.dev> <180992.rc919276874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180992#discussion_r919379959
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portals/lxqt.nix b/nixos/modules/config/xdg/portals/lxqt.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  options.xdg.portal.lxqt = {
> +    enable = mkEnableOption ''
> +      Desktop portal for LXQt desktops.
> +
> +      This will add the <package>lxqt.xdg-desktop-portal-lxqt</package>
> +      package (with the extra Qt styles) into the
> +      <option>xdg.portal.extraPortals</option> option.

This is what I get on my notebook with `man configuration.nix`:
```man
       xdg.portal.lxqt.enable
           Whether to enable Desktop portal for LXQt desktops.

           This will add the lxqt.xdg-desktop-portal-lxqt package (with the extra Qt styles) into
           the xdg.portal.extraPortals option. .

           Type: boolean

           Default: false

           Example: true

           Declared by:
               <nixpkgs/nixos/modules/config/xdg/portals/lxqt.nix>
```
It looks good to me (maybe except for the uppercase **Desktop**).

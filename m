From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Cinnamon v4.8
Date: Sun, 07 Feb 2021 07:23:59 +0000
Message-ID: <112147.rc571570628@nixpkgs.nixlore.dev>
In-Reply-To: <112147.patch.048ccae8c5ef@nixpkgs.nixlore.dev>
References: <112147@nixpkgs.nixlore.dev> <112147.patch.048ccae8c5ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112147#discussion_r571570628
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
> @@ -42,32 +41,29 @@
> [...]
> +    sha256 = "sha256-4DMXQYH1/RjLhgrn55I7Vkk6+gGsR+OVmiwxVHUIyro=";
>    };
>  
>    patches = [
>      # remove dbus-glib
> -    (fetchpatch {
> +    /* (fetchpatch {
>        url = "https://github.com/linuxmint/cinnamon/commit/ce99760fa15c3de2e095b9a5372eeaca646fbed1.patch";

in cinnamon-session we patch to use dbus-glib instead of elogind. not sure if we need that patch then?

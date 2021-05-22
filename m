From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lemonbar, lemonbar-xft: update and cleanup
Date: Sat, 22 May 2021 14:57:40 +0000
Message-ID: <124031.rc637413673@nixpkgs.nixlore.dev>
In-Reply-To: <124031.patch.0331c3ecf479@nixpkgs.nixlore.dev>
References: <124031@nixpkgs.nixlore.dev> <124031.patch.0331c3ecf479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124031#discussion_r637413673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/lemonbar/xft.nix b/pkgs/applications/window-managers/lemonbar/xft.nix
> @@ -1,23 +1,25 @@
> [...]
>  
> -  meta = {
> +  meta = with lib; {
>      description = "A lightweight xcb based bar with XFT-support";
> -    homepage = "https://github.com/krypt-n/bar";
> -    license = "Custom";
> -    platforms = lib.platforms.linux;
> +    homepage = "https://github.com/drscream/bar";

```suggestion
    homepage = "https://github.com/drscream/lemonbar-xft";
```

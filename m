From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.night-theme-switcher: 50 -> 53
Date: Fri, 22 Oct 2021 09:10:30 +0000
Message-ID: <142346.rc734370056@nixpkgs.nixlore.dev>
In-Reply-To: <142346.patch.1b63e748aebc@nixpkgs.nixlore.dev>
References: <142346@nixpkgs.nixlore.dev> <142346.patch.1b63e748aebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142346#discussion_r734370056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/night-theme-switcher/default.nix b/pkgs/desktops/gnome/extensions/night-theme-switcher/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "53";
>  
>    src = fetchFromGitLab {
>      owner = "rmnvgr";
>      repo = "nightthemeswitcher-gnome-shell-extension";
> -    rev = "v${version}";
> -    sha256 = "0rs08kr3wizs1vpkmm6pbcvnn7rz47yrq7vnb1s8d58yda9a850d";
> +    rev = "${version}";

```suggestion
    rev = version;
```

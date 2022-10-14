From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [Obsoleted] Pantheon: default to mutter 42
Date: Fri, 14 Oct 2022 19:48:20 +0000
Message-ID: <174279.rc996086142@nixpkgs.nixlore.dev>
In-Reply-To: <174279@nixpkgs.nixlore.dev>
References: <174279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174279#discussion_r996086142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
> @@ -73,8 +73,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    gnome-settings-daemon = callPackage ./core/gnome-settings-daemon { };
>  
> -  # Using 3.38 to match Mutter used in Pantheon
> -  gnome-settings-daemon338 = callPackage ./core/gnome-settings-daemon/3.38 { };
> +  # Using 42 to match Mutter used in Pantheon
> +  gnome-settings-daemon42 = callPackage ./core/gnome-settings-daemon/42 { };

```suggestion
  gnome-settings-daemon42 = callPackage ./core/gnome-settings-daemon/42.nix { };
```
The structure right now is a bit weird. Normally we would do this.

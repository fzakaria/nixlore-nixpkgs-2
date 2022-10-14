From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [Obsoleted] Pantheon: default to mutter 42
Date: Fri, 14 Oct 2022 19:48:51 +0000
Message-ID: <174279.rc996086439@nixpkgs.nixlore.dev>
In-Reply-To: <174279@nixpkgs.nixlore.dev>
References: <174279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174279#discussion_r996086439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
> @@ -94,8 +94,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    mutter = callPackage ./core/mutter { };
>  
> -  # Needed for elementary's gala and greeter until support for higher versions is provided
> -  mutter338 = callPackage ./core/mutter/3.38 { };
> +  # Needed for Pantheon's gala, wingpanel and greeter until support for higher versions is provided.
> +  mutter42 = callPackage ./core/mutter/42 { };

```suggestion
  mutter42 = callPackage ./core/mutter/42.nix { };
```

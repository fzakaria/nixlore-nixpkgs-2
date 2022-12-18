From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.inhibit_gnome: init at 0.1.3
Date: Sun, 18 Dec 2022 16:52:36 +0000
Message-ID: <203838.rc1051632545@nixpkgs.nixlore.dev>
In-Reply-To: <203838.patch.13c9d909c7d6@nixpkgs.nixlore.dev>
References: <203838@nixpkgs.nixlore.dev> <203838.patch.13c9d909c7d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203838#discussion_r1051632545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30679,6 +30679,7 @@ with pkgs;
>    mpvScripts = recurseIntoAttrs {
>      autoload = callPackage ../applications/video/mpv/scripts/autoload.nix {};
>      convert = callPackage ../applications/video/mpv/scripts/convert.nix {};
> +    inhibit_gnome = callPackage ../applications/video/mpv/scripts/inhibit_gnome.nix {};

```suggestion
    inhibit_gnome = callPackage ../applications/video/mpv/scripts/inhibit-gnome.nix {};
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnomeExtensions: add patch framework and fix extensions
Date: Tue, 28 Sep 2021 20:30:08 +0000
Message-ID: <137131.rc717939624@nixpkgs.nixlore.dev>
In-Reply-To: <137131.patch.49041cd82eea@nixpkgs.nixlore.dev>
References: <137131@nixpkgs.nixlore.dev> <137131.patch.49041cd82eea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137131#discussion_r717939624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  ddcutil,
> +  gjs,
> +}:

```suggestion
{ lib
, ddcutil
, gjs
}:
```

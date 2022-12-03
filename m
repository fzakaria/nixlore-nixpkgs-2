From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: remove `inherit (*xorg) *`'s
Date: Sat, 03 Dec 2022 18:15:59 +0000
Message-ID: <195874.rc1038816098@nixpkgs.nixlore.dev>
In-Reply-To: <195874.rc1002359582@nixpkgs.nixlore.dev>
References: <195874@nixpkgs.nixlore.dev> <195874.rc1002359582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195874#discussion_r1038816098
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/mousetweaks/default.nix b/pkgs/applications/accessibility/mousetweaks/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchurl, pkg-config
>  , glib, gtk3, gnome, gsettings-desktop-schemas, wrapGAppsHook
> -, libX11, libXtst, libXfixes, libXcursor
> +, xorg

When can you not use the darwin set

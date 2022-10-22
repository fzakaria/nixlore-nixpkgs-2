From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: remove `inherit (*xorg) *`'s
Date: Sat, 22 Oct 2022 05:35:37 +0000
Message-ID: <195874.rc1002359582@nixpkgs.nixlore.dev>
In-Reply-To: <195874.patch.61c3058bcb48@nixpkgs.nixlore.dev>
References: <195874@nixpkgs.nixlore.dev> <195874.patch.61c3058bcb48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195874#discussion_r1002359582
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/mousetweaks/default.nix b/pkgs/applications/accessibility/mousetweaks/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchurl, pkg-config
>  , glib, gtk3, gnome, gsettings-desktop-schemas, wrapGAppsHook
> -, libX11, libXtst, libXfixes, libXcursor
> +, xorg

I am genuinely confused.

Sometimes I can't use `darwin` and instead I list all the Apple libraries.

But here xorg should be injected as a dependency and its subpackages be specified ad hoc?

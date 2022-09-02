From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lots of cross fixes
Date: Fri, 02 Sep 2022 18:38:28 +0000
Message-ID: <189397.rc961924935@nixpkgs.nixlore.dev>
In-Reply-To: <189397.rc961858618@nixpkgs.nixlore.dev>
References: <189397@nixpkgs.nixlore.dev> <189397.rc961858618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189397#discussion_r961924935
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-characters/default.nix b/pkgs/desktops/gnome/apps/gnome-characters/default.nix
> @@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
>      python3
>      desktop-file-utils
>      wrapGAppsHook4
> +    gjs

`buildInputs` I am fine with since `gjs` is an interpreter used for running the app. But it should not be necessary at build time, as far as I can tell.

From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lots of cross fixes
Date: Fri, 02 Sep 2022 19:28:18 +0000
Message-ID: <189397.rc961953391@nixpkgs.nixlore.dev>
In-Reply-To: <189397.rc961858618@nixpkgs.nixlore.dev>
References: <189397@nixpkgs.nixlore.dev> <189397.rc961858618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189397#discussion_r961953391
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-characters/default.nix b/pkgs/desktops/gnome/apps/gnome-characters/default.nix
> @@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
>      python3
>      desktop-file-utils
>      wrapGAppsHook4
> +    gjs

https://gitlab.gnome.org/GNOME/gnome-characters/-/merge_requests/82


and applied

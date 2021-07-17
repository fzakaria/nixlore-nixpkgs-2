From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pantheon.elementary-files: 4.5.0 -> 6.0.0
Date: Sat, 17 Jul 2021 09:44:45 +0000
Message-ID: <130368.rc671664735@nixpkgs.nixlore.dev>
In-Reply-To: <130368.patch.944b6a9083e4@nixpkgs.nixlore.dev>
References: <130368@nixpkgs.nixlore.dev> <130368.patch.944b6a9083e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130368#discussion_r671664735
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/elementary-files/default.nix b/pkgs/desktops/pantheon/apps/elementary-files/default.nix
> @@ -73,22 +75,24 @@ stdenv.mkDerivation rec {
>      libdbusmenu-gtk3
>      libgee
>      libgit2-glib
> +    libhandy
>      libnotify
>      libunity

Does not seem to be used any more.

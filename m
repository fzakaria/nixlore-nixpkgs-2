From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pango,harfbuzz: fix cross-OS builds
Date: Wed, 01 Feb 2023 15:09:34 +0000
Message-ID: <213998.rc1093354469@nixpkgs.nixlore.dev>
In-Reply-To: <213998.patch.e993a7bb357b@nixpkgs.nixlore.dev>
References: <213998@nixpkgs.nixlore.dev> <213998.patch.e993a7bb357b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213998#discussion_r1093354469
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
> @@ -39,10 +40,9 @@ stdenv.mkDerivation rec {
>      meson ninja
>      glib # for glib-mkenum
>      pkg-config
> -    gobject-introspection
>      gi-docgen

`gi-docgen` is used for devdoc.

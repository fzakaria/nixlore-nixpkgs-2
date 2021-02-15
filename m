From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-session: Fix 2 minute shutdown delay
Date: Mon, 15 Feb 2021 03:03:02 +0000
Message-ID: <113171.rc575919523@nixpkgs.nixlore.dev>
In-Reply-To: <113171.rc575919075@nixpkgs.nixlore.dev>
References: <113171@nixpkgs.nixlore.dev> <113171.rc575919075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113171#discussion_r575919523
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-session/default.nix b/pkgs/desktops/gnome-3/core/gnome-session/default.nix
> @@ -21,6 +22,10 @@ stdenv.mkDerivation rec {
>        grep = "${gnugrep}/bin/grep";
>        bash = "${bash}/bin/bash";
>      })
> +    (fetchpatch {

Updated.

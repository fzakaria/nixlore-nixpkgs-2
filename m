From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GNOME Updates
Date: Sun, 06 Nov 2022 04:55:20 +0000
Message-ID: <199709.rc1014769221@nixpkgs.nixlore.dev>
In-Reply-To: <199709@nixpkgs.nixlore.dev>
References: <199709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199709#discussion_r1014769221
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gedit/default.nix b/pkgs/desktops/gnome/apps/gedit/default.nix
> @@ -25,11 +25,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "gedit";
> -  version = "43.alpha";
> +  version = "43.1";

Ugh, the [NEWS](https://gitlab.gnome.org/GNOME/gedit/-/blob/master/NEWS) says:

> * Come back to the source code of gedit 40.0 and continue again from there.
  It is based on the Tepl and Amtk libraries.

Maybe we revert the dependency changes in #160305

Also it looks like in [this commit](https://gitlab.gnome.org/GNOME/gedit/-/commit/f20c462777f5345b8aa99b02c27aa4d49c474853) gtk_doc option now defaults to true

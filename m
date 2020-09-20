From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluej: init at 4.2.2
Date: Sun, 20 Sep 2020 10:54:18 +0000
Message-ID: <98204.rc491679365@nixpkgs.nixlore.dev>
In-Reply-To: <98204.rc491677639@nixpkgs.nixlore.dev>
References: <98204@nixpkgs.nixlore.dev> <98204.rc491677639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98204#discussion_r491679365
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluej/default.nix b/pkgs/applications/editors/bluej/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchurl, makeWrapper, jetbrains }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bluej";
> +  version = "4.2.2";
> +  src = fetchurl {
> +    url = "https://www.bluej.org/download/files/BlueJ-linux-${builtins.replaceStrings ["."] [""] version}.deb";
> +    sha256 = "sha256-XCJB8iCOmPz5qtfHooK88W5v1UP6pf2wuZs00QIxE8M=";

Probably because I'm using nix unstable. This is what TOFU gave me. I've updated it to the hex version of that base64 string.

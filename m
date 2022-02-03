From: "selene57" <selene57@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] levuaska-gtk-theme: init at 1.0
Date: Thu, 03 Feb 2022 05:14:15 +0000
Message-ID: <157654.rc798217419@nixpkgs.nixlore.dev>
In-Reply-To: <157654.rc797577946@nixpkgs.nixlore.dev>
References: <157654@nixpkgs.nixlore.dev> <157654.rc797577946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157654#discussion_r798217419
X-GitHub-Login: selene57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/levuaska-gtk-theme/default.nix b/pkgs/data/themes/levuaska-gtk-theme/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, gtk_engines }:
> +
> +stdenv.mkDerivation {

stdenvNoCC does indeed work. I have amended my commit to incorporate this change. Thank you!

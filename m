From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tym: init at 3.3.0
Date: Mon, 11 Jul 2022 17:27:48 +0000
Message-ID: <176276.rc918184802@nixpkgs.nixlore.dev>
In-Reply-To: <176276.patch.08e983e720d6@nixpkgs.nixlore.dev>
References: <176276@nixpkgs.nixlore.dev> <176276.patch.08e983e720d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176276#discussion_r918184802
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/tym/default.nix b/pkgs/applications/terminal-emulators/tym/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchurl, pkg-config, gtk3, vte, lua5_3, pcre2 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tym";
> +  version = "3.3.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/ndaaman/${pname}/releases/download/${version}/${pname}-${version}.tar.gz";

ndaaman maight have changed their name to endaaman. if so update url.

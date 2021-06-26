From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 20:58:55 +0000
Message-ID: <126531.rc659223220@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc651163900@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc651163900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659223220
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/vikunja/frontend.nix b/pkgs/servers/web-apps/vikunja/frontend.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, lib, fetchurl, unzip, ... }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "vikunja-frontend";
> +  version = "0.17.0";
> +  src = fetchurl {
> +    url = "https://dl.vikunja.io/frontend/${pname}-${version}.zip";

My attempt at packaging is [here](https://kolaente.dev/vikunja/desktop-nix/src/branch/main/frontend/default.nix) but it has the wired error from the bug @jtojnar mentioned. I did have some success building it on 21.05 but not reliably.

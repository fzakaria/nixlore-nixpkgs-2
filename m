From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sun, 27 Jun 2021 12:38:38 +0000
Message-ID: <126531.rc659315549@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc651163900@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc651163900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659315549
X-GitHub-Login: leona-ya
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

I have just taken some time to test again exactly and then this error also occurred several times. Therefore I would suggest to take the pre-build variant again, if not someone has an idea for a fix.

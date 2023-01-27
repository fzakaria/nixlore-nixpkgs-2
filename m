From: "fehrenbach" <fehrenbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frink: init at 2023-01-05
Date: Fri, 27 Jan 2023 13:39:36 +0000
Message-ID: <212801.rc1088972157@nixpkgs.nixlore.dev>
In-Reply-To: <212801.rc1088527787@nixpkgs.nixlore.dev>
References: <212801@nixpkgs.nixlore.dev> <212801.rc1088527787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212801#discussion_r1088972157
X-GitHub-Login: fehrenbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/frink/default.nix b/pkgs/development/tools/frink/default.nix
> @@ -0,0 +1,35 @@
> +{ pkgs }:
> +with pkgs;
> +let
> +  jar = fetchurl {
> +    url = "https://frinklang.org/frinkjar/frink.jar";

Nope, not that I could find :(
I will contact the author to ask if there are maybe undocumented versioned jars around somewhere.

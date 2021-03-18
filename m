From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide (darwin): fix or enable darwin build for many packages (6)
Date: Thu, 18 Mar 2021 15:54:18 +0000
Message-ID: <116600.rc597003023@nixpkgs.nixlore.dev>
In-Reply-To: <116600.rc596325210@nixpkgs.nixlore.dev>
References: <116600@nixpkgs.nixlore.dev> <116600.rc596325210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116600#discussion_r597003023
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zdelta/default.nix b/pkgs/tools/compression/zdelta/default.nix
> @@ -1,16 +1,24 @@
> [...]
> -  name = "zdelta-2.1";
> -  builder = ./builder.sh;
> +  pname = "zdelta";
> +  version = "2.1";
> +
>    src = fetchurl {
> -    url = "${meta.homepage}/downloads/${name}.tar.gz";
> +    url = "http://cis.poly.edu/zdelta/downloads/${pname}-${version}.tar.gz";

~~Maybe you have automatic HTTPS redirection on. It curls fine.~~

EDIT: doesn't seem to exist anymore.

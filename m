From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pikchr: init at unstable-2021-04-07
Date: Sat, 10 Apr 2021 19:47:42 +0000
Message-ID: <119006.rc611085837@nixpkgs.nixlore.dev>
In-Reply-To: <119006.rc611055162@nixpkgs.nixlore.dev>
References: <119006@nixpkgs.nixlore.dev> <119006.rc611055162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119006#discussion_r611085837
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pikchr/default.nix b/pkgs/tools/graphics/pikchr/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "pikchr";
> +  version = "unstable-2021-04-07";
> +
> +  src = fetchurl {
> +    url = "https://pikchr.org/home/tarball/90b6d5b4a3834ff0/pikchr.tar.gz";

As far as I understand, tags should appear [here](https://pikchr.org/home/taglist), but there isn't any, so no.

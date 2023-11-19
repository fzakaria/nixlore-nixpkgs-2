From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Sun, 19 Nov 2023 19:24:09 +0000
Message-ID: <186462.rc1398479662@nixpkgs.nixlore.dev>
In-Reply-To: <186462.rc1397107981@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.rc1397107981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1398479662
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Bio-BigFile/default.nix b/pkgs/development/perl-modules/Bio-BigFile/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +
> +  buildInputs = [
> +    BioPerl
> +    IOString
> +    libpng
> +    libmysqlclient
> +    openssl

Unfortunately adding `zlib` is not enough due to some nested Makefile.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Fri, 17 Nov 2023 11:17:17 +0000
Message-ID: <186462.rc1397111991@nixpkgs.nixlore.dev>
In-Reply-To: <186462.rc1397107981@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.rc1397107981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1397111991
X-GitHub-Login: doronbehar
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

If indeed adding `zlib` is fixing the issue, perhaps this change could be done to the main `kent/default.nix` expression.

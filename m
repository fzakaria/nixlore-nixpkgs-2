From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Package updates
Date: Fri, 19 Nov 2021 12:16:01 +0000
Message-ID: <146535.rc753143853@nixpkgs.nixlore.dev>
In-Reply-To: <146535.patch.7f08416298a8@nixpkgs.nixlore.dev>
References: <146535@nixpkgs.nixlore.dev> <146535.patch.7f08416298a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146535#discussion_r753143853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/tcsh/default.nix b/pkgs/shells/tcsh/default.nix
> @@ -1,24 +1,31 @@
> [...]
> -      "ftp://ftp.astron.com/pub/tcsh/${pname}-${version}.tar.gz"
> -      "ftp://ftp.astron.com/pub/tcsh/old/${pname}-${version}.tar.gz"
> -      "ftp://ftp.funet.fi/pub/unix/shells/tcsh/${pname}-${version}.tar.gz"
> +      "http://ftp.funet.fi/pub/mirrors/ftp.astron.com/pub/tcsh/${pname}-${version}.tar.gz"
>        "ftp://ftp.funet.fi/pub/unix/shells/tcsh/old/${pname}-${version}.tar.gz"
> +      "ftp://ftp.funet.fi/pub/unix/shells/tcsh/${pname}-${version}.tar.gz"
> +      "ftp://ftp.astron.com/pub/tcsh/old/${pname}-${version}.tar.gz"
> +      "ftp://ftp.astron.com/pub/tcsh/${pname}-${version}.tar.gz"

Maybe this can be moved to mirror://

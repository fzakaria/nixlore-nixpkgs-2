From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] A bunch of small updates
Date: Thu, 10 Mar 2022 13:03:53 +0000
Message-ID: <163232.rc823695282@nixpkgs.nixlore.dev>
In-Reply-To: <163232.patch.aea2be707028@nixpkgs.nixlore.dev>
References: <163232@nixpkgs.nixlore.dev> <163232.patch.aea2be707028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163232#discussion_r823695282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/tcsh/default.nix b/pkgs/shells/tcsh/default.nix
> @@ -7,20 +7,21 @@
> [...]
> -      "ftp://ftp.funet.fi/pub/unix/shells/tcsh/${pname}-${version}.tar.gz"
> -      "ftp://ftp.astron.com/pub/tcsh/old/${pname}-${version}.tar.gz"
> +      "http://ftp.funet.fi/pub/mirrors/ftp.astron.com/pub/tcsh/old/${pname}-${version}.tar.gz"
> +
>        "ftp://ftp.astron.com/pub/tcsh/${pname}-${version}.tar.gz"
> +      "ftp://ftp.astron.com/pub/tcsh/old/${pname}-${version}.tar.gz"
> +      "ftp://ftp.funet.fi/pub/unix/shells/tcsh/${pname}-${version}.tar.gz"
> +      "ftp://ftp.funet.fi/pub/unix/shells/tcsh/old/${pname}-${version}.tar.gz"

Maybe move this to mirrors://

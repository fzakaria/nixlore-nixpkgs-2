From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] setup.sh: verify that `find` is from findutils
Date: Wed, 15 Jun 2022 19:02:06 +0000
Message-ID: <177693.rc898316891@nixpkgs.nixlore.dev>
In-Reply-To: <177693.rc897540277@nixpkgs.nixlore.dev>
References: <177693@nixpkgs.nixlore.dev> <177693.rc897540277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177693#discussion_r898316891
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1022,6 +1022,15 @@ configurePhase() {
>              fixLibtool "$i"
>          done
>  
> +        # Make sure `find` is the full `find` from findutils, rather
> +        # than from busybox or some other implementation.  This is
> +        # analogous to `shellcheck shell=bash` at the top of this

:embarrassed:

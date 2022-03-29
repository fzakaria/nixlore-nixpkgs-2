From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geos: 3.9.1 -> 3.10.2
Date: Tue, 29 Mar 2022 19:54:03 +0000
Message-ID: <165322.rc837857426@nixpkgs.nixlore.dev>
In-Reply-To: <165322.patch.6a3cd2f6d718@nixpkgs.nixlore.dev>
References: <165322@nixpkgs.nixlore.dev> <165322.patch.6a3cd2f6d718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165322#discussion_r837857426
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geos/default.nix b/pkgs/development/libraries/geos/default.nix
> @@ -1,22 +1,33 @@
> [...]
>    };
>  
> +  buildInputs = [ cmake ];
> +
>    enableParallelBuilding = true;
>  
> -  # https://trac.osgeo.org/geos/ticket/993
> -  configureFlags = lib.optional stdenv.isAarch32 "--disable-inline";

question: for `geos39` do we want to keep this line ?

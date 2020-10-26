From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linbox: backport upstream fixes
Date: Mon, 26 Oct 2020 09:05:17 +0000
Message-ID: <101382.rc511807391@nixpkgs.nixlore.dev>
In-Reply-To: <101382.rc511801790@nixpkgs.nixlore.dev>
References: <101382@nixpkgs.nixlore.dev> <101382.rc511801790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101382#discussion_r511807391
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/linbox/default.nix b/pkgs/development/libraries/linbox/default.nix
> @@ -36,6 +35,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  patches = [
> +    ./patches/linbox-pr256-part2.patch # TODO: Remove on 1.7.0 update
> +  ];
> +
> +  postPatch = ''
> +    # Part of https://github.com/linbox-team/linbox/pull/249
> +    # TODO: Remove on 1.7.0 update

OK.

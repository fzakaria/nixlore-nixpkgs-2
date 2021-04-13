From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update kbd, add tests
Date: Tue, 13 Apr 2021 00:23:17 +0000
Message-ID: <119096.rc612037577@nixpkgs.nixlore.dev>
In-Reply-To: <119096.rc611257019@nixpkgs.nixlore.dev>
References: <119096@nixpkgs.nixlore.dev> <119096.rc611257019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119096#discussion_r612037577
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kbd/default.nix b/pkgs/os-specific/linux/kbd/default.nix
> @@ -57,16 +39,16 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> -
>    buildInputs = [ check pam ];
>    nativeBuildInputs = [ autoreconfHook pkg-config flex ];
>  
> -  makeFlags = [ "setowner=" ];

It wasn't @abbradar but @edolstra in 65e004b75775fa4e3d5f9a40be92e0655774b005.

Nevertheless, there is no ocurrence of `setowner` anywhere in the source code, so I think it's fine to drop this.

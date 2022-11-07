From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npush: fix build
Date: Mon, 07 Nov 2022 01:18:41 +0000
Message-ID: <199927.rc1014933590@nixpkgs.nixlore.dev>
In-Reply-To: <199927.rc1014933141@nixpkgs.nixlore.dev>
References: <199927@nixpkgs.nixlore.dev> <199927.rc1014933141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199927#discussion_r1014933590
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/npush/default.nix b/pkgs/games/npush/default.nix
> @@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
>    makeFlags = [
>      "CC=${stdenv.cc.targetPrefix}c++"
>    ];
> +  NIX_CFLAGS_COMPILE = "-Wno-error=format-security";

Feel free to provide a fixup.

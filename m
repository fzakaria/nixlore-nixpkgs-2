From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litebrowser, litehtml: init
Date: Tue, 08 Nov 2022 11:55:52 +0000
Message-ID: <200051.rc1016523992@nixpkgs.nixlore.dev>
In-Reply-To: <200051.rc1016277222@nixpkgs.nixlore.dev>
References: <200051@nixpkgs.nixlore.dev> <200051.rc1016277222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200051#discussion_r1016523992
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/litehtml/default.nix b/pkgs/development/libraries/litehtml/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    "-DEXTERNAL_GUMBO=ON"
> +  ];
> +
> +  meta = with lib; {
> +    dscription = "Fast and lightweight HTML/CSS rendering engine";

I already fixed that in the last force push, I wonder why ofborg didn't pick it up

@GrahamcOfBorg eval

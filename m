From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix on darwin by using makeBinaryWrapper
Date: Thu, 12 May 2022 21:15:01 +0000
Message-ID: <172749.rc871815759@nixpkgs.nixlore.dev>
In-Reply-To: <172749.rc871798118@nixpkgs.nixlore.dev>
References: <172749@nixpkgs.nixlore.dev> <172749.rc871798118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172749#discussion_r871815759
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10251,7 +10251,7 @@ with pkgs;
>    silc_server = callPackage ../servers/silc-server { };
>  
>    sile = callPackage ../tools/typesetting/sile {
> -    lua = lua5_4;
> +    lua = lua5_3;

Me either. But sile is working with Lua 5.4 on other platforms and we just went though a big discussion to get it there, so this feels like a needless regression.

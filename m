From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bump luarocks packages
Date: Sun, 22 Oct 2023 10:46:14 +0000
Message-ID: <258819.rc1367881505@nixpkgs.nixlore.dev>
In-Reply-To: <258819.rc1349566441@nixpkgs.nixlore.dev>
References: <258819@nixpkgs.nixlore.dev> <258819.rc1349566441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258819#discussion_r1367881505
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -270,6 +270,13 @@ with prev;
>    });
>  
>    lua-iconv = prev.lua-iconv.overrideAttrs (oa: {
> +    # rockspec is broken https://github.com/ittner/lua-iconv/issues/8
> +    src = fetchFromGitHub {

indeed, I removed it

From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various lua changes/cleanup
Date: Sat, 11 Sep 2021 23:10:19 +0000
Message-ID: <136615.rc706702449@nixpkgs.nixlore.dev>
In-Reply-To: <136615.rc706700349@nixpkgs.nixlore.dev>
References: <136615@nixpkgs.nixlore.dev> <136615.rc706700349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136615#discussion_r706702449
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -132,7 +107,7 @@ with self; {
>      };
>    };
>  
> -  vicious = toLuaModule(stdenv.mkDerivation rec {
> +  vicious = luaLib.toLuaModule( stdenv.mkDerivation rec {

why ?

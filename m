From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix on darwin by using makeBinaryWrapper
Date: Fri, 13 May 2022 19:11:38 +0000
Message-ID: <172749.rc872706763@nixpkgs.nixlore.dev>
In-Reply-To: <172749.rc872475019@nixpkgs.nixlore.dev>
References: <172749@nixpkgs.nixlore.dev> <172749.rc872475019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172749#discussion_r872706763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchurl, readline
>  , compat ? false
>  , callPackage
> -, makeWrapper
> +, makeBinaryWrapper

The override would need to be done here https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/lua-5/default.nix

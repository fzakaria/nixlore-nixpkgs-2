From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prefer `pname` and `version` in `mkDerivation`s instead of `name`
Date: Tue, 18 May 2021 07:55:49 +0000
Message-ID: <123438.rc634135831@nixpkgs.nixlore.dev>
In-Reply-To: <123438.rc634097394@nixpkgs.nixlore.dev>
References: <123438@nixpkgs.nixlore.dev> <123438.rc634097394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123438#discussion_r634135831
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ursadb/default.nix b/pkgs/servers/ursadb/default.nix
> @@ -1,7 +1,7 @@
> [...]
>  
> -stdenv.mkDerivation {
> -  name = "ursadb";
> +stdenv.mkDerivation rec {
> +  pname = "ursadb";
>    version = "1.2.0";
>  
>    src = fetchurl {

Done in https://github.com/NixOS/nixpkgs/pull/123438/commits/a8f24f8ed468bf721e5a233401d9cf44c7da6412.

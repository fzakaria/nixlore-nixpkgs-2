From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttyd: 1.6.1 -> 1.6.3, generate blob from source
Date: Thu, 05 Aug 2021 09:37:32 +0000
Message-ID: <110978.rc683294758@nixpkgs.nixlore.dev>
In-Reply-To: <110978.patch.9a71251fd2cf@nixpkgs.nixlore.dev>
References: <110978@nixpkgs.nixlore.dev> <110978.patch.9a71251fd2cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110978#discussion_r683294758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ttyd/default.nix b/pkgs/servers/ttyd/default.nix
> @@ -1,30 +1,60 @@
>  { lib, stdenv, fetchFromGitHub
>  , pkg-config, cmake, xxd
>  , openssl, libwebsockets, json_c, libuv, zlib
> +, python3, nodejs-slim, yarn, fixup_yarn_lock
> +, callPackage
>  }:
>  
>  with builtins;

```suggestion
```

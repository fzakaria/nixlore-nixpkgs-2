From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: fix build with libressl 3.5.x
Date: Thu, 14 Jul 2022 12:08:16 +0000
Message-ID: <181375.rc921081840@nixpkgs.nixlore.dev>
In-Reply-To: <181375.patch.a59654ade0f1@nixpkgs.nixlore.dev>
References: <181375@nixpkgs.nixlore.dev> <181375.patch.a59654ade0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181375#discussion_r921081840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libevent/default.nix b/pkgs/development/libraries/libevent/default.nix
> @@ -1,5 +1,6 @@
>  { lib, stdenv, fetchurl, findutils, fixDarwinDylibNames
>  , sslSupport? true, openssl
> +, fetchpatch
>  }:
>  
>  assert sslSupport -> openssl != null;

```suggestion
```

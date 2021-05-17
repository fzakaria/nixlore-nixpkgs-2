From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libreswan: 3.2 -> 4.4
Date: Mon, 17 May 2021 23:44:15 +0000
Message-ID: <123254.rc633934681@nixpkgs.nixlore.dev>
In-Reply-To: <123254.patch.1e05d6d67f62@nixpkgs.nixlore.dev>
References: <123254@nixpkgs.nixlore.dev> <123254.patch.1e05d6d67f62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123254#discussion_r633934681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/libreswan/default.nix b/pkgs/tools/networking/libreswan/default.nix
> @@ -1,101 +1,151 @@
> [...]
> +    nss.tools which
>    ];
>  in
>  
> -assert docs -> xmlto != null;
>  assert stdenv.isLinux -> libselinux != null;
>  
>  stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```

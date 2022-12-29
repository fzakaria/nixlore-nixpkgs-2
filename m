From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyrsa: 3.0.8 -> 3.1.1
Date: Thu, 29 Dec 2022 15:03:16 +0000
Message-ID: <207911.rc1059001469@nixpkgs.nixlore.dev>
In-Reply-To: <207911.patch.aebbd7a48385@nixpkgs.nixlore.dev>
References: <207911@nixpkgs.nixlore.dev> <207911.patch.aebbd7a48385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207911#discussion_r1059001469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/easyrsa/default.nix b/pkgs/tools/networking/easyrsa/default.nix
> @@ -1,33 +1,42 @@
> -{ lib, stdenv, fetchFromGitHub, openssl, runtimeShell }:
> +{ lib, stdenv, fetchFromGitHub, openssl, makeWrapper, runtimeShell }:
>  
>  let

```suggestion
```

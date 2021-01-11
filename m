From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: 4.5.1.3 -> 4.5.2
Date: Mon, 11 Jan 2021 18:28:57 +0000
Message-ID: <109038.rc555253883@nixpkgs.nixlore.dev>
In-Reply-To: <109038.patch.bf89c491bbab@nixpkgs.nixlore.dev>
References: <109038@nixpkgs.nixlore.dev> <109038.patch.bf89c491bbab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109038#discussion_r555253883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/coturn/default.nix b/pkgs/servers/coturn/default.nix
> @@ -1,17 +1,24 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, openssl, libevent }:
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, fetchpatch
> +, openssl
> +, libevent
> +, pkgconfig

```suggestion
, pkg-config
```

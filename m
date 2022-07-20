From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss-mdns: 0.10.0 -> 0.15.1
Date: Wed, 20 Jul 2022 18:30:15 +0000
Message-ID: <182236.rc925937005@nixpkgs.nixlore.dev>
In-Reply-To: <182236.patch.cec55883678b@nixpkgs.nixlore.dev>
References: <182236@nixpkgs.nixlore.dev> <182236.patch.cec55883678b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182236#discussion_r925937005
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nss-mdns/default.nix b/pkgs/tools/networking/nss-mdns/default.nix
> @@ -1,14 +1,18 @@
> -{ fetchurl, lib, stdenv, fetchpatch }:
> +{ fetchurl, lib, pkgs, stdenv, fetchpatch, fetchFromGitHub }:

```suggestion
{ fetchurl, lib, autoreconfHook, pkg-config, stdenv, fetchpatch, fetchFromGitHub }:
```

Do not pass all of pkgs here, pass individual packages as required

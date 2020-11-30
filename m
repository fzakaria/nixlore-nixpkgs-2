From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] botan2: 2.9.0 -> 2.17.2
Date: Mon, 30 Nov 2020 16:07:58 +0000
Message-ID: <105461.rc532712157@nixpkgs.nixlore.dev>
In-Reply-To: <105461.patch.4630fcf686b7@nixpkgs.nixlore.dev>
References: <105461@nixpkgs.nixlore.dev> <105461.patch.4630fcf686b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105461#discussion_r532712157
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/botan/generic.nix b/pkgs/development/libraries/botan/generic.nix
> @@ -1,6 +1,7 @@
>  { stdenv, fetchurl, python, bzip2, zlib, gmp, openssl, boost
>  # Passed by version specific builders
>  , baseVersion, revision, sha256
> +, srcext ? "tar.xz"

lets keep these camelCase:
```suggestion
, sourceExtension ? "tar.xz"
```

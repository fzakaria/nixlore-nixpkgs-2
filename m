From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devilutionx: 1.2.1 -> 1.3.0
Date: Sun, 07 Nov 2021 05:00:24 +0000
Message-ID: <144569.rc744202909@nixpkgs.nixlore.dev>
In-Reply-To: <144569.patch.573849ce89f5@nixpkgs.nixlore.dev>
References: <144569@nixpkgs.nixlore.dev> <144569.patch.573849ce89f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144569#discussion_r744202909
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/smpq/default.nix b/pkgs/applications/misc/smpq/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchurl, cmake, StormLib, libtomcrypt, bzip2, zlib }:

```suggestion
{ lib, stdenv, fetchurl, cmake, StormLib }:
```

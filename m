From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonarr: 2.0.0.5344 -> 3.0.5.1144
Date: Thu, 11 Mar 2021 19:59:05 +0000
Message-ID: <115944.rc592681041@nixpkgs.nixlore.dev>
In-Reply-To: <115944.patch.bdbb07ad6b31@nixpkgs.nixlore.dev>
References: <115944@nixpkgs.nixlore.dev> <115944.patch.bdbb07ad6b31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115944#discussion_r592681041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sonarr/default.nix b/pkgs/servers/sonarr/default.nix
> @@ -1,30 +1,33 @@
> -{ lib, stdenv, fetchurl, mono, libmediainfo, sqlite, curl, makeWrapper, ... }:
> +{ lib, stdenv, fetchurl, mono, libmediainfo, sqlite, curl, makeWrapper, nixosTests, ... }:

```suggestion
{ lib, stdenv, fetchurl, mono, libmediainfo, sqlite, curl, makeWrapper, nixosTests }:
```

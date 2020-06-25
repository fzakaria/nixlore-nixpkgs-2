From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] CloudCompare, pdal, libe57format, MeshLabXML
Date: Thu, 25 Jun 2020 22:33:49 +0000
Message-ID: <91523.rc445875062@nixpkgs.nixlore.dev>
In-Reply-To: <91523.patch.4e8e63f2784d@nixpkgs.nixlore.dev>
References: <91523@nixpkgs.nixlore.dev> <91523.patch.4e8e63f2784d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91523#discussion_r445875062
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pdal/default.nix b/pkgs/development/libraries/pdal/default.nix
> @@ -0,0 +1,101 @@
> +{
> +  stdenv,
> +  fetchFromGitHub,
> +  fetchpatch,
> +
> +  cmake,
> +  pkgconfig,

canonical name > alias
```suggestion
  pkg-config,
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pufferpanel: build frontend from source
Date: Thu, 15 Jun 2023 09:19:33 +0000
Message-ID: <234124.rc1230712119@nixpkgs.nixlore.dev>
In-Reply-To: <234124.patch.da4bcf47c5d0@nixpkgs.nixlore.dev>
References: <234124@nixpkgs.nixlore.dev> <234124.patch.da4bcf47c5d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234124#discussion_r1230712119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pufferpanel/default.nix b/pkgs/servers/pufferpanel/default.nix
> @@ -1,43 +1,58 @@
> [...]
>  , fetchFromGitHub
> -, makeWrapper
> -, fetchzip
>  , fetchpatch
> -, pathDeps ? [ ]
> +, applyPatches
> +, buildGoModule
> +, pkgsBuildBuild # buildNpmPackage

```suggestion
, buildNpmPackage
```

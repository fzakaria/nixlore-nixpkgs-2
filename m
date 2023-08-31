From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.terser: use buildNpmPackage
Date: Thu, 31 Aug 2023 10:25:45 +0000
Message-ID: <252499.rc1311425382@nixpkgs.nixlore.dev>
In-Reply-To: <252499.patch.75c7894435da@nixpkgs.nixlore.dev>
References: <252499@nixpkgs.nixlore.dev> <252499.patch.75c7894435da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252499#discussion_r1311425382
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/terser/default.nix b/pkgs/development/tools/misc/terser/default.nix
> @@ -0,0 +1,22 @@
> +{ buildNpmPackage, fetchFromGitHub, lib, ... }:

```suggestion
{ buildNpmPackage, fetchFromGitHub, lib}:
```

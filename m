From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.0.21 -> 2.0.23
Date: Wed, 22 Jul 2020 21:39:43 +0000
Message-ID: <93670.rc459099445@nixpkgs.nixlore.dev>
In-Reply-To: <93670.patch.9f74a469515f@nixpkgs.nixlore.dev>
References: <93670@nixpkgs.nixlore.dev> <93670.patch.9f74a469515f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93670#discussion_r459099445
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/miniflux/default.nix b/pkgs/servers/miniflux/default.nix
> @@ -1,17 +1,18 @@
> -{ stdenv, buildGoPackage, fetchFromGitHub, installShellFiles }:
> +{ stdenv, buildGoPackage, fetchFromGitHub, installShellFiles, nixosTests }:
>  
>  buildGoPackage rec {

Did you consider also migrating this to the new `buildGoModule` function?
The project seems to have `go.mod` and `go.sum` at https://github.com/miniflux/miniflux/tree/2.0.22

From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.0.21 -> 2.0.23
Date: Thu, 23 Jul 2020 14:45:28 +0000
Message-ID: <93670.rc459504838@nixpkgs.nixlore.dev>
In-Reply-To: <93670.rc459099445@nixpkgs.nixlore.dev>
References: <93670@nixpkgs.nixlore.dev> <93670.rc459099445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93670#discussion_r459504838
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/miniflux/default.nix b/pkgs/servers/miniflux/default.nix
> @@ -1,17 +1,18 @@
> -{ stdenv, buildGoPackage, fetchFromGitHub, installShellFiles }:
> +{ stdenv, buildGoPackage, fetchFromGitHub, installShellFiles, nixosTests }:
>  
>  buildGoPackage rec {

Yeah, I needed to use the `go.mod` to begin with to get it to build at all using vgo2nix.

But I've pushed a fixup to migrate to `buildGoModule`, I can squash them if you think the changes are reasonable :)

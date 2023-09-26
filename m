From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goodhosts: init at v1.1.1
Date: Tue, 26 Sep 2023 06:51:20 +0000
Message-ID: <256548.rc1336705442@nixpkgs.nixlore.dev>
In-Reply-To: <256548.patch.d75c2dbb23b9@nixpkgs.nixlore.dev>
References: <256548@nixpkgs.nixlore.dev> <256548.patch.d75c2dbb23b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256548#discussion_r1336705442
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/goodhosts/default.nix b/pkgs/tools/networking/goodhosts/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, buildGoModule, fetchFromGitHub, testers }:
> +
> +buildGoModule rec {
> +  pname = "goodhosts";
> +  version = "v1.1.0";

the commit version isn't matching
> [goodhosts-cli: init at 2.12.2](https://github.com/NixOS/nixpkgs/pull/256548/commits/8503166860f7b710508651c5336e92855a07b3c8)

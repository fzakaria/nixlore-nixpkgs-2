From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Fri, 12 Jun 2020 03:30:12 +0000
Message-ID: <89453.rc439187709@nixpkgs.nixlore.dev>
In-Reply-To: <89453.patch.148138e9de76@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev> <89453.patch.148138e9de76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#discussion_r439187709
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vend/default.nix b/pkgs/development/tools/vend/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule {
> +  pname = "vend";
> +  version = "unstable-2020-06-04";
> +
> +  # A permanent fork from master is maintained to avoid non deterministic go tidy

can we just fetch https://github.com/c00w/vend/commit/49899829b1e4bcd22ee3ba2d12bc76863196cb03 as a patch?

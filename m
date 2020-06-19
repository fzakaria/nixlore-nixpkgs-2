From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Fri, 19 Jun 2020 00:18:31 +0000
Message-ID: <89453.rc442567250@nixpkgs.nixlore.dev>
In-Reply-To: <89453.rc439187709@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev> <89453.rc439187709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#discussion_r442567250
X-GitHub-Login: c00w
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

*shrug* flipped to patch.

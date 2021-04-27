From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-go-grpc: init at 1.1.0
Date: Tue, 27 Apr 2021 20:08:57 +0000
Message-ID: <120553.rc621563922@nixpkgs.nixlore.dev>
In-Reply-To: <120553.rc619902432@nixpkgs.nixlore.dev>
References: <120553@nixpkgs.nixlore.dev> <120553.rc619902432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120553#discussion_r621563922
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-go-grpc/default.nix b/pkgs/development/tools/protoc-gen-go-grpc/default.nix
> @@ -0,0 +1,29 @@
> +{ buildGoPackage
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +buildGoPackage rec {

With `buildGoModule` you just need use `modRoot` argument instead of `subPackages`. It is not subpackage but submodule.

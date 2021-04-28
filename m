From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-go-grpc: init at 1.1.0
Date: Wed, 28 Apr 2021 19:21:09 +0000
Message-ID: <120553.rc622471093@nixpkgs.nixlore.dev>
In-Reply-To: <120553.rc619902432@nixpkgs.nixlore.dev>
References: <120553@nixpkgs.nixlore.dev> <120553.rc619902432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120553#discussion_r622471093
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

No, not really. However for me `buildGoModule` is easier for use with go modules and will probaly support go 1.17 out of the box.

From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-go-grpc: init at 1.1.0
Date: Wed, 28 Apr 2021 07:37:06 +0000
Message-ID: <120553.rc621894976@nixpkgs.nixlore.dev>
In-Reply-To: <120553.rc619902432@nixpkgs.nixlore.dev>
References: <120553@nixpkgs.nixlore.dev> <120553.rc619902432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120553#discussion_r621894976
X-GitHub-Login: raboof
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

That indeed works, thanks!

Do you have any insight into whether we should prefer `buildGoModule` or `buildGoPackage`? #84826 seemed somewhat inconclusive (to my untrained eyes)

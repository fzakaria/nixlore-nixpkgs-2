From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-go-grpc: init at 1.1.0
Date: Mon, 26 Apr 2021 00:05:25 +0000
Message-ID: <120553.rc619902510@nixpkgs.nixlore.dev>
In-Reply-To: <120553.patch.8a4abd956fff@nixpkgs.nixlore.dev>
References: <120553@nixpkgs.nixlore.dev> <120553.patch.8a4abd956fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120553#discussion_r619902510
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-go-grpc/default.nix b/pkgs/development/tools/protoc-gen-go-grpc/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = with lib; {
> +    description = "The Go language implementation of gRPC. HTTP/2 based RPC";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.raboof ];
> +    platforms = platforms.all;

This is wrong. Go only support a subset of unix and buildGoModule sets the correct platform already.

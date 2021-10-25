From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-grpc-web: 1.2.1 -> 1.3.0
Date: Mon, 25 Oct 2021 09:59:59 +0000
Message-ID: <141751.rc735445341@nixpkgs.nixlore.dev>
In-Reply-To: <141751.rc729781089@nixpkgs.nixlore.dev>
References: <141751@nixpkgs.nixlore.dev> <141751.rc729781089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141751#discussion_r735445341
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/protoc-gen-grpc-web.nix b/nixos/tests/protoc-gen-grpc-web.nix
> @@ -0,0 +1,14 @@
> +import ./make-test-python.nix ({ pkgs, lib, ... }: {
> +  name = "protoc-gen-grpc-web";
> +  meta.maintainers = with lib.maintainers; [ jk ];
> +
> +  machine = { pkgs, ... }: {

Moved to checkPhase

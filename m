From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Tue, 15 Nov 2022 13:17:07 +0000
Message-ID: <200788.rc1022775341@nixpkgs.nixlore.dev>
In-Reply-To: <200788.patch.d76127f9fef3@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev> <200788.patch.d76127f9fef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#discussion_r1022775341
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, fetchFromGitHub, buildGoModule, git, nodejs, protobuf, protoc-gen-go, protoc-gen-go-grpc }:
> +let
> +  version = "1.6.3";

Please inline this as well, and use `buildGoModule rec {..`

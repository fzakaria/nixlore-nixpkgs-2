From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Sat, 12 Nov 2022 22:19:18 +0000
Message-ID: <200788.rc1020812719@nixpkgs.nixlore.dev>
In-Reply-To: <200788.rc1020674800@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev> <200788.rc1020674800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#discussion_r1020812719
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, fetchFromGitHub, buildGoModule, protobuf, protoc-gen-go, protoc-gen-go-grpc }:
> +let
> +  src = fetchFromGitHub {
> +    owner = "vercel";
> +    repo = "turbo";
> +    rev = "69681a3396c377f5bc663bf3f942a62034694f29";

I used a tag instead

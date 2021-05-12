From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrap: init at 0.3.1
Date: Wed, 12 May 2021 20:50:46 +0000
Message-ID: <121563.rc631389671@nixpkgs.nixlore.dev>
In-Reply-To: <121563.rc631145646@nixpkgs.nixlore.dev>
References: <121563@nixpkgs.nixlore.dev> <121563.rc631145646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121563#discussion_r631389671
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/wrap/default.nix b/pkgs/tools/text/wrap/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, buildGoModule, fetchFromGitHub, makeWrapper, courier-prime }:
> +
> +buildGoModule rec {
> +  pname = "wrap";
> +  version = "unstable-2021-04-13";

Use https://github.com/Wraparound/wrap/commit/b72c280b6eddba9ec7b3507c1f143eb28a85c9c1.patch .

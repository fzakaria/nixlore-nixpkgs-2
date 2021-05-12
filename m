From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrap: init at 0.3.1
Date: Wed, 12 May 2021 20:44:52 +0000
Message-ID: <121563.rc631384698@nixpkgs.nixlore.dev>
In-Reply-To: <121563.rc631145646@nixpkgs.nixlore.dev>
References: <121563@nixpkgs.nixlore.dev> <121563.rc631145646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121563#discussion_r631384698
X-GitHub-Login: austinbutler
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

We'd want the fetchpatch pinned to a commit though, right? Not to `develop`?

Like https://github.com/Wraparound/wrap/compare/v0.3.1...b72c280b6eddba9ec7b3507c1f143eb28a85c9c1.patch

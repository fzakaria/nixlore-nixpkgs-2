From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Wed, 20 Jan 2021 16:52:23 +0000
Message-ID: <108055.rc561121017@nixpkgs.nixlore.dev>
In-Reply-To: <108055.patch.239c301752b1@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.patch.239c301752b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r561121017
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole-ftl/default.nix b/pkgs/tools/networking/pihole-ftl/default.nix
> @@ -0,0 +1,42 @@
> +{ cmake, gmp, fetchFromGitHub, libidn, nettle, readline, stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pihole-ftl";
> +  version = "5.3.4";

Since this hasn't been merged yet, would it be possible to bump to `5.5.1`? It looks like a vulnerability was patched in `5.5`.

From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Sun, 28 Mar 2021 02:57:30 +0000
Message-ID: <108055.rc602821574@nixpkgs.nixlore.dev>
In-Reply-To: <108055.rc561121017@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.rc561121017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r602821574
X-GitHub-Login: JamieMagee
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

Sent out an update to 5.7

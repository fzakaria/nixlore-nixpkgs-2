From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] banana-cursor: init at 1.0.0
Date: Mon, 24 Jul 2023 07:05:39 +0000
Message-ID: <244304.rc1271835154@nixpkgs.nixlore.dev>
In-Reply-To: <244304.rc1267798148@nixpkgs.nixlore.dev>
References: <244304@nixpkgs.nixlore.dev> <244304.rc1267798148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244304#discussion_r1271835154
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/banana-cursor/default.nix b/pkgs/data/icons/banana-cursor/default.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +stdenv.mkDerivation rec {

I took the liberty of changing this, should be good to go now.

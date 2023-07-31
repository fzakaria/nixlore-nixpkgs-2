From: "TheRealKeto" <TheRealKeto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldid-procursus: init at 2.1.5-procursus7
Date: Mon, 31 Jul 2023 21:51:02 +0000
Message-ID: <245131.rc1279919415@nixpkgs.nixlore.dev>
In-Reply-To: <245131.rc1278356132@nixpkgs.nixlore.dev>
References: <245131@nixpkgs.nixlore.dev> <245131.rc1278356132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245131#discussion_r1279919415
X-GitHub-Login: TheRealKeto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ldid-procursus/default.nix b/pkgs/development/tools/ldid-procursus/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, pkg-config
> +, libplist
> +, openssl
> +}:
> +
> +stdenv.mkDerivation rec {

Thanks for the review!

I've looked at all documentation and other linked information and all requested changes have been implemented :)

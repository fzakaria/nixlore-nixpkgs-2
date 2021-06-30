From: "tuxinaut" <tuxinaut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] complete-alias: init at 1.10.0
Date: Wed, 30 Jun 2021 08:36:11 +0000
Message-ID: <128551.rc661250088@nixpkgs.nixlore.dev>
In-Reply-To: <128551.rc661052915@nixpkgs.nixlore.dev>
References: <128551@nixpkgs.nixlore.dev> <128551.rc661052915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128551#discussion_r661250088
X-GitHub-Login: tuxinaut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/complete-alias/default.nix b/pkgs/tools/misc/complete-alias/default.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, fetchFromGitHub
> +, stdenv
> +}:
> +
> +stdenv.mkDerivation rec {

:+1:

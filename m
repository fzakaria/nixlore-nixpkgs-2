From: "21eleven" <21eleven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azeret-mono: init at 1.0
Date: Sat, 02 Sep 2023 21:35:08 +0000
Message-ID: <250276.rc1313999224@nixpkgs.nixlore.dev>
In-Reply-To: <250276.rc1313964103@nixpkgs.nixlore.dev>
References: <250276@nixpkgs.nixlore.dev> <250276.rc1313964103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250276#discussion_r1313999224
X-GitHub-Login: 21eleven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/azeret-mono/default.nix b/pkgs/data/fonts/azeret-mono/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenvNoCC, fetchFromGitHub }:
> +
> +stdenvNoCC.mkDerivation rec {

Thank you for this helpful comment. I now realize that my original `rec` was unnecessary. I appreciate the info on `finalAttrs` nonetheless.

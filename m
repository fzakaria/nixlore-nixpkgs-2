From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edgetpu-compiler: init at 15.0
Date: Wed, 23 Jun 2021 20:59:23 +0000
Message-ID: <127909.rc657457415@nixpkgs.nixlore.dev>
In-Reply-To: <127909.patch.c98d1b514e85@nixpkgs.nixlore.dev>
References: <127909@nixpkgs.nixlore.dev> <127909.patch.c98d1b514e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127909#discussion_r657457415
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/robotics/edgetpu-compiler/default.nix b/pkgs/development/libraries/science/robotics/edgetpu-compiler/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, fetchurl
> +, lib
> +, libcxx
> +, stdenv
> +}:
> +let
> +  dpkgSha256 = "ce03822053c2bddbb8640eaa988396ae66f9bc6b9d6d671914acd1727c2b445a";
> +in

Move this `let ... in` to before the `fetchurl` since it's only used there.

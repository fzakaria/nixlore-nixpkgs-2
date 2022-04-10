From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.img2pdf: 0.4.3 -> 0.4.4
Date: Sun, 10 Apr 2022 01:31:06 +0000
Message-ID: <168044.rc846699203@nixpkgs.nixlore.dev>
In-Reply-To: <168044.patch.97ae59ebc033@nixpkgs.nixlore.dev>
References: <168044@nixpkgs.nixlore.dev> <168044.patch.97ae59ebc033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168044#discussion_r846699203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/img2pdf/default.nix b/pkgs/development/python-modules/img2pdf/default.nix
> @@ -19,23 +19,14 @@
> [...]
> -    sha256 = "sha256-jlHFBD76lddRSBtRYHGgBvh8KkBZlhqaxD7COJFd4J8=";
> +    sha256 = "8ec898a9646523fd3862b154f3f47cd52609c24cc3e2dc1fb5f0168f0cbe793c";
>    };
>  
> -  patches = [
> -    # Disable tests broken by Pillow 9.0.0
> -    # https://gitlab.mister-muffin.de/josch/img2pdf/issues/130#issuecomment-586
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.

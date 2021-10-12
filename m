From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sage: 9.4 -> 9.5
Date: Tue, 12 Oct 2021 12:59:42 +0000
Message-ID: <140889.rc727112681@nixpkgs.nixlore.dev>
In-Reply-To: <140889.patch.cecbb55fb0e8@nixpkgs.nixlore.dev>
References: <140889@nixpkgs.nixlore.dev> <140889.patch.cecbb55fb0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140889#discussion_r727112681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/default.nix b/pkgs/applications/science/math/sage/default.nix
> @@ -59,7 +63,7 @@ let
>    # the env-locations file.
>    sage-env = callPackage ./sage-env.nix {
>      sagelib = python3.pkgs.sagelib;
> -    sage_docbuild = python3.pkgs.sage_docbuild;
> +    sage-docbuild = python3.pkgs.sage-docbuild;

Would it be easy to add an alias for this?

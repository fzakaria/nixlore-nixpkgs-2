From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jax: 0.2.28 -> 0.3.0
Date: Mon, 14 Feb 2022 21:02:03 +0000
Message-ID: <159099.rc806236025@nixpkgs.nixlore.dev>
In-Reply-To: <159099.rc806109049@nixpkgs.nixlore.dev>
References: <159099@nixpkgs.nixlore.dev> <159099.rc806109049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159099#discussion_r806236025
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treeo/default.nix b/pkgs/development/python-modules/treeo/default.nix
> @@ -8,21 +9,16 @@
>  
>  buildPythonPackage rec {
>    pname = "treeo";
> -  version = "0.4.0";
> +  version = "unstable-2022-02-11";

Just left a comment on https://github.com/NixOS/nixpkgs/pull/159933, I suggest we unbundle `treeo` versioning issue and deal with it in that separate PR so that you can go ahead and merge this one?

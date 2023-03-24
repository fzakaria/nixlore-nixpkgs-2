From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] megam: add megam.opt binary and cleanup derivation
Date: Fri, 24 Mar 2023 17:39:44 +0000
Message-ID: <168773.rc1147889478@nixpkgs.nixlore.dev>
In-Reply-To: <168773.patch.d443805fe39d@nixpkgs.nixlore.dev>
References: <168773@nixpkgs.nixlore.dev> <168773.patch.d443805fe39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168773#discussion_r1147889478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/megam/default.nix b/pkgs/applications/science/misc/megam/default.nix
> @@ -22,33 +26,39 @@ stdenv.mkDerivation {
> [...]
> -          than the iterative scaling techniques used in almost every
> -          other maxent package out there.  '';
> +    longDescription = ''
> +      The software here is an implementation of maximum likelihood and maximum a
> +      posterior optimization of the parameters of these models. The algorithms
> +      used are much more efficient than the iterative scaling techniques used in
> +      almost every other maxent package out there.
> +    '';

We could trim the empty lines here and do you want to add yourself as a maintainer?

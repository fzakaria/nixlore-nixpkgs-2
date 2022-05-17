From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: 1.1.2 -> 1.2
Date: Tue, 17 May 2022 03:13:38 +0000
Message-ID: <173184.rc874322401@nixpkgs.nixlore.dev>
In-Reply-To: <173184.rc873205974@nixpkgs.nixlore.dev>
References: <173184@nixpkgs.nixlore.dev> <173184.rc873205974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173184#discussion_r874322401
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -53,11 +53,14 @@ let
> [...]
>  
> -  src = fetchurl {
> -    url = "https://media.inkscape.org/dl/resources/file/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-P/5UoG0LJaTNi260JFNu8e0gW+E0Q6Oc1DfIx7ibltE=";
> +  src = fetchFromGitLab {
> +    owner = "inkscape";
> +    repo = "inkscape";
> +    rev = "dc2aedaf03f19bd890529a9e4720a02465fa1b6c";

I attempted fetching the tar.gz source tarball. It seems the submodules aren't included it.

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cgal: init at unstable-20220516
Date: Sat, 21 May 2022 18:34:17 +0000
Message-ID: <173278.rc878747152@nixpkgs.nixlore.dev>
In-Reply-To: <173278.patch.fa9e1bdfe8c0@nixpkgs.nixlore.dev>
References: <173278@nixpkgs.nixlore.dev> <173278.patch.fa9e1bdfe8c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173278#discussion_r878747152
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cgal/default.nix b/pkgs/development/python-modules/cgal/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +toPythonModule (stdenv.mkDerivation rec {
> +  pname = "cgal";
> +  version = "unstable-20220516";
> +
> +  src = fetchFromGitHub {
> +    owner = "CGAL";
> +    repo = "cgal-swig-bindings";
> +    rev = version;

`unstable-20220516` is not a tag

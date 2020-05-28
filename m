From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.skein: init at 0.8.0
Date: Thu, 28 May 2020 21:42:25 +0000
Message-ID: <89099.rc432140685@nixpkgs.nixlore.dev>
In-Reply-To: <89099.patch.a5bdbb895d9c@nixpkgs.nixlore.dev>
References: <89099@nixpkgs.nixlore.dev> <89099.patch.a5bdbb895d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89099#discussion_r432140685
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    mkdir -p skein/java
> +    ln -s ${skeinJar} skein/java/skein.jar
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://jcristharif.com/skein";
> +    description = "A tool and library for easily deploying applications on Apache YARN";
> +    license = licenses.bsd3;

please add yourself as a maintainer

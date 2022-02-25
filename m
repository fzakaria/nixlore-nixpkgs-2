From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Fri, 25 Feb 2022 17:10:34 +0000
Message-ID: <154764.rc814945343@nixpkgs.nixlore.dev>
In-Reply-To: <154764.patch.0dda2d3888eb@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.patch.0dda2d3888eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r814945343
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -0,0 +1,167 @@
> [...]
> +    # Get the build
> +    if [ ! -d dist ]; then
> +        mkdir dist
> +    fi
> +    cp pip-build/dist/*.whl dist/
> +  '';
> +
> +  installPhase = ''

the default builder does this

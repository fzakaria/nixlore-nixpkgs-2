From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freefem: init at unstable-2023-02-27
Date: Fri, 03 Feb 2023 05:28:03 +0000
Message-ID: <214155.rc1095368464@nixpkgs.nixlore.dev>
In-Reply-To: <214155.patch.f8c7fb46d699@nixpkgs.nixlore.dev>
References: <214155@nixpkgs.nixlore.dev> <214155.patch.f8c7fb46d699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214155#discussion_r1095368464
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/freefem/default.nix b/pkgs/applications/science/physics/freefem/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +      provided FreeFEM language. FreeFEM offers a large list of finite
> +      elements, like the Lagrange, Taylor-Hood, etc., usable in the
> +      continuous and discontinuous Galerkin method framework.
> +    '';
> +    homepage = "https://freefem.org";
> +    changelog = "https://github.com/FreeFem/FreeFem-sources/blob/master/CHANGELOG.md";
> +    platforms = platforms.linux;
> +    license = licenses.gpl3;

It appears to be under `lgpl3Plus`, checked https://github.com/FreeFem/FreeFem-sources/blob/master/LICENSE.md and https://src.fedoraproject.org/rpms/freefem++/blob/rawhide/f/freefem++.spec

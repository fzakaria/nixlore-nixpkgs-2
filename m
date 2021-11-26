From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Fri, 26 Nov 2021 13:33:51 +0000
Message-ID: <147486.rc757500394@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r757500394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    src = fetchurl {
> +      url = "https://gitlab.desy.de/thomas.white/${name}/-/archive/${version}/${name}-${version}.tar.gz";
> +      sha256 = "1vbrjbbi0bra814i4fbdcbh5x3i6kn8yz72hv0gf67hz1l25pxms";
> +    };
> +
> +    # - pkg-config to find eigen
> +    # - meson/ninja is the build system
> +    # - why it needs git, I don't know

Do you still have the error message when git is missing? I can't find the usage either.
Also the comments could be removed. It is quite obvious why and standard meson, ninja and pkg-config are needed.

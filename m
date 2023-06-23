From: "proofconstruction" <proofconstruction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fortran-fpm: init at 0.9.0
Date: Fri, 23 Jun 2023 20:15:36 +0000
Message-ID: <239035.rc1240332369@nixpkgs.nixlore.dev>
In-Reply-To: <239035.rc1240091786@nixpkgs.nixlore.dev>
References: <239035@nixpkgs.nixlore.dev> <239035.rc1240091786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239035#discussion_r1240332369
X-GitHub-Login: proofconstruction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/fortran-fpm/default.nix b/pkgs/tools/package-management/fortran-fpm/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/fortran-lang/fpm/releases/download/v${version}/fpm-${version}.F90";
> +    sha256 = "sha256-VWs4g7odtv1iyZunFD8el+u0CXKcQgnwOqPG/JcMzj8=";
> +  };
> +
> +  buildPath = "build/bootstrap";
> +in

Thanks for the info; do you have a link to discussion about this? I'd like to make sure we update the relevant parts of the nixpkgs manual with the style guide

From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonmin: init at 1.8.8
Date: Mon, 28 Feb 2022 03:34:04 +0000
Message-ID: <161883.rc815559003@nixpkgs.nixlore.dev>
In-Reply-To: <161883.rc815332339@nixpkgs.nixlore.dev>
References: <161883@nixpkgs.nixlore.dev> <161883.rc815332339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161883#discussion_r815559003
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/bonmin/default.nix b/pkgs/development/libraries/science/math/bonmin/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    gfortran
> +    pkg-config
> +  ];
> +  buildInputs = [
> +    blas

Thanks!

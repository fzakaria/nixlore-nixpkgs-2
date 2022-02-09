From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: init at 2.2.5-beta
Date: Wed, 09 Feb 2022 08:26:38 +0000
Message-ID: <158489.rc802385032@nixpkgs.nixlore.dev>
In-Reply-To: <158489.rc800896153@nixpkgs.nixlore.dev>
References: <158489@nixpkgs.nixlore.dev> <158489.rc800896153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158489#discussion_r802385032
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/keyd/default.nix b/pkgs/tools/inputmethods/keyd/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-Mb5LU8xsX8H/k3yMQiaCw4BVMphxNo25HPE0sMWTD8Y=";
> +  };
> +  installPhase = ''
> +    make install DESTDIR=$out PREFIX=
> +  '';
> +

I think it's the other way around (set prefix, unset deskdir)

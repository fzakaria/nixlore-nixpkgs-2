From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segyio: init at 1.9.9
Date: Sun, 24 Apr 2022 19:47:54 +0000
Message-ID: <170113.rc857171126@nixpkgs.nixlore.dev>
In-Reply-To: <170113.rc857156062@nixpkgs.nixlore.dev>
References: <170113@nixpkgs.nixlore.dev> <170113.rc857156062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170113#discussion_r857171126
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "sha256-L3u5BHS5tARS2aIiQbumADkuzw1Aw4Yuav8H8tRNYNg=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ninja python ];
> +  buildInputs = [ scikit-build ];
> +
> +  doCheck = true;
> +  checkInputs = [ pytest numpy ];

> Nevertheless, that is bound not to work since the pytest is called withing the cmake build. 

Ok, this works correctly them.

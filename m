From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagsuite: init at 1.80
Date: Wed, 28 Sep 2022 17:53:01 +0000
Message-ID: <188718.rc982704999@nixpkgs.nixlore.dev>
In-Reply-To: <188718.rc982452635@nixpkgs.nixlore.dev>
References: <188718@nixpkgs.nixlore.dev> <188718.rc982452635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188718#discussion_r982704999
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/pagsuite/default.nix b/pkgs/applications/science/math/pagsuite/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    gmp
> +    scalp
> +  ];
> +
> +  enableParallelBuilding = false;

I can no longer reproduce the build failure, so I removed it.

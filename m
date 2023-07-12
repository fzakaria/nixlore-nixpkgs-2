From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.prophet: init at 1.1.4
Date: Wed, 12 Jul 2023 12:45:47 +0000
Message-ID: <242952.rc1261126388@nixpkgs.nixlore.dev>
In-Reply-To: <242952.rc1260464761@nixpkgs.nixlore.dev>
References: <242952@nixpkgs.nixlore.dev> <242952.rc1260464761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242952#discussion_r1261126388
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmdstanpy/default.nix b/pkgs/development/python-modules/cmdstanpy/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-9kAd3rbSctWEhAzB6RiQlbg5/uVxGIghYLus8hWzBFQ=";
> +  };
> +
> +  patches = [ ./use-nix-cmdstan-path.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace cmdstanpy/utils/cmdstan.py \

Well, I couldn't get it to work for some reason. IMO it's okay as it is now, but if you know how to make it work with your method, I'll use that.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uarray: 0.6.0 -> 0.8.2
Date: Thu, 04 Feb 2021 19:47:28 +0000
Message-ID: <111927.rc570499137@nixpkgs.nixlore.dev>
In-Reply-To: <111927.rc570287377@nixpkgs.nixlore.dev>
References: <111927@nixpkgs.nixlore.dev> <111927.rc570287377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111927#discussion_r570499137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uarray/default.nix b/pkgs/development/python-modules/uarray/default.nix
> @@ -1,33 +1,40 @@
> [...]
> +    # in the next release after 0.8.2
> +    fetchpatch {
> +      url = "https://github.com/Quansight-Labs/uarray/commit/a2012fc7bb94b3773eb402c6fe1ba1a894ea3d18.patch";
> +      sha256 = "1qqh407qg5dz6x766mya2bxrk0ffw5h17k478f5kcs53g4dyfc3s";
> +    }
> +  )];
>  
> +  checkInputs = [ pytest pytestcov ];

I think preCheck should be executed before pytestCheckHook.

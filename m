From: "jperras" <jperras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pycritty: init at 0.3.5
Date: Sat, 26 Jun 2021 18:47:31 +0000
Message-ID: <128166.rc659210961@nixpkgs.nixlore.dev>
In-Reply-To: <128166.rc659186494@nixpkgs.nixlore.dev>
References: <128166@nixpkgs.nixlore.dev> <128166.rc659186494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128166#discussion_r659210961
X-GitHub-Login: jperras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycritty/default.nix b/pkgs/development/python-modules/pycritty/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  propagatedBuildInputs = [ pyyaml ];
> +
> +  postPatch = ''
> +    # remove custom install
> +    substituteInPlace setup.py \
> +      --replace "'install': PostInstallHook," ""
> +  '';

Oh, I misunderstood the patch suggestion I think - this was a duplicate. My bad! Reading the Github interface is difficult at times 😓

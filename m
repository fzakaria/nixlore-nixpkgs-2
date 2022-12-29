From: "hv15" <hv15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] sac2c: init at v1.3.3-MijasCosta-1026-g3af2
Date: Thu, 29 Dec 2022 14:06:23 +0000
Message-ID: <207183.rc1058972526@nixpkgs.nixlore.dev>
In-Reply-To: <207183@nixpkgs.nixlore.dev>
References: <207183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207183#discussion_r1058972526
X-GitHub-Login: hv15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sac2c/sac2c-unwrapped.nix b/pkgs/development/compilers/sac2c/sac2c-unwrapped.nix
> @@ -0,0 +1,64 @@
> [...]
> +    "-DCUDA=on"
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    libxslt
> +    gnum4
> +    python3

This can, almost certainly, be dropped. Python is only needed for the sac2c _install_ manager (see under the `scripts/` directory). In the case of nix this is moot...

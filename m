From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryzenadj: init at 0.8.2
Date: Fri, 04 Jun 2021 17:14:31 +0000
Message-ID: <125705.rc645730784@nixpkgs.nixlore.dev>
In-Reply-To: <125705.patch.c24962b17aef@nixpkgs.nixlore.dev>
References: <125705@nixpkgs.nixlore.dev> <125705.patch.c24962b17aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125705#discussion_r645730784
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzenadj/default.nix b/pkgs/os-specific/linux/ryzenadj/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "RyzenAdj";
> +    rev = "b19903e9e487f32fa8e714fe9da0ff121030d657";
> +    sha256 = "182l9nchlpl4yr568n86086glkr607rif92wnwc7v3aym62ch6ld";
> +  };
> +
> +  nativeBuildInputs = [ pciutils cmake ];
> +
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];

This is set by default.

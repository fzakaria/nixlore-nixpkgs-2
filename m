From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryzenadj: init at 0.8.2
Date: Sat, 05 Jun 2021 15:24:00 +0000
Message-ID: <125705.rc646003068@nixpkgs.nixlore.dev>
In-Reply-To: <125705.rc645772036@nixpkgs.nixlore.dev>
References: <125705@nixpkgs.nixlore.dev> <125705.rc645772036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125705#discussion_r646003068
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzenadj/default.nix b/pkgs/os-specific/linux/ryzenadj/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "182l9nchlpl4yr568n86086glkr607rif92wnwc7v3aym62ch6ld";
> +  };
> +
> +  nativeBuildInputs = [ pciutils cmake ];
> +
> +  installPhase = ''
> +    install -D libryzenadj.so $out/lib
> +    install -D ryzenadj $out/bin

Adjusted.

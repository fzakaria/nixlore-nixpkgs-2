From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rsactftool: init at unstable-2022-07-28
Date: Tue, 16 Aug 2022 00:01:39 +0000
Message-ID: <184550.rc946231500@nixpkgs.nixlore.dev>
In-Reply-To: <184550.rc939559707@nixpkgs.nixlore.dev>
References: <184550@nixpkgs.nixlore.dev> <184550.rc939559707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184550#discussion_r946231500
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/yafu/default.nix b/pkgs/applications/science/math/yafu/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +      gmp
> +    ];
> +
> +    installPhase = ''
> +      install -Dt $out/lib libysieve.*
> +      install -Dt $out/include *.h
> +    '';
> +  };

Cheers :)

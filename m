From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rsactftool: init at unstable-2022-07-28
Date: Sat, 06 Aug 2022 18:33:43 +0000
Message-ID: <184550.rc939559707@nixpkgs.nixlore.dev>
In-Reply-To: <184550.patch.dae3f56e74fe@nixpkgs.nixlore.dev>
References: <184550@nixpkgs.nixlore.dev> <184550.patch.dae3f56e74fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184550#discussion_r939559707
X-GitHub-Login: pbsds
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

Why are these not separate packages? Not a strict requirement, but at least a justification in the form of a comment is warranted.

From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comby: init at 1.5.1
Date: Wed, 02 Jun 2021 20:43:47 +0000
Message-ID: <123986.rc644307160@nixpkgs.nixlore.dev>
In-Reply-To: <123986.rc644001509@nixpkgs.nixlore.dev>
References: <123986@nixpkgs.nixlore.dev> <123986.rc644001509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123986#discussion_r644307160
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/comby/default.nix b/pkgs/development/tools/comby/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +        homepage = "https://comby.dev";
> +      };
> +    };
> +
> +  combyKernel = mkCombyPackage {
> +    pname = "comby-kernel";
> +    extraBuildInputs = [ ocamlPackages.re ocamlPackages.angstrom ];
> +    extraNativeInputs = [ ocamlPackages.ppx_here ];

No they’re not, I removed them.

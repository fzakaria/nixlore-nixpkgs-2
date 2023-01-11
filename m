From: "joedevivo" <joedevivo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zimfw: init at 1.11.0
Date: Wed, 11 Jan 2023 14:20:42 +0000
Message-ID: <208919.rc1067049914@nixpkgs.nixlore.dev>
In-Reply-To: <208919.rc1066235286@nixpkgs.nixlore.dev>
References: <208919@nixpkgs.nixlore.dev> <208919.rc1066235286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208919#discussion_r1067049914
X-GitHub-Login: joedevivo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zimfw/default.nix b/pkgs/shells/zsh/zimfw/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    ## zim only needs this one file to be installed.
> +    sparseCheckout = [ "zimfw.zsh" ];
> +    sha256 = "sha256-BmzYAgP5Z77VqcpAB49cQLNuvQX1qcKmAh9BuXsy2pA=";
> +  };
> +  strictDeps = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +  dontPatch = true;

tbh I based everything on `../zplug/default.nix`. I'm happy to apply all of your suggestions.

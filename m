From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zimfw: init at 1.11.0
Date: Wed, 11 Jan 2023 14:37:41 +0000
Message-ID: <208919.rc1067070661@nixpkgs.nixlore.dev>
In-Reply-To: <208919.rc1066235286@nixpkgs.nixlore.dev>
References: <208919@nixpkgs.nixlore.dev> <208919.rc1066235286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208919#discussion_r1067070661
X-GitHub-Login: lilyinstarlight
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

I think the `repo = pname` one isn't that bad if you really want to leave it, but all of the other changes probably should be applied (and zplug was added a few years ago so some best practices have been changed or more strictly enforced since then)

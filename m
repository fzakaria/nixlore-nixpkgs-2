From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zimfw: init at 1.11.0
Date: Tue, 10 Jan 2023 19:38:53 +0000
Message-ID: <208919.rc1066235286@nixpkgs.nixlore.dev>
In-Reply-To: <208919.patch.288a8815e07e@nixpkgs.nixlore.dev>
References: <208919@nixpkgs.nixlore.dev> <208919.patch.288a8815e07e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208919#discussion_r1066235286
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

```suggestion
```

The other two are fine, but is there any compelling reason to set `dontPatch = true`? (especially if, e.g., someone overrides to add a patch file)

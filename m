From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wiretrustee: init at 0.3.3
Date: Sun, 07 Nov 2021 19:08:02 +0000
Message-ID: <141032.rc744302202@nixpkgs.nixlore.dev>
In-Reply-To: <141032.patch.35535a379b02@nixpkgs.nixlore.dev>
References: <141032@nixpkgs.nixlore.dev> <141032.patch.35535a379b02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141032#discussion_r744302202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wiretrustee/default.nix b/pkgs/tools/networking/wiretrustee/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "wiretrustee";
> +    rev = "v${version}";
> +    sha256 = "051c234rvjjkadjhwxs7x3lph40pidvkx7si1cvsrlcnyjrcddcy";
> +  };
> +
> +  vendorSha256 = "1sz5lbw0cvzspg19n45x8kx5xhs26hf2a726ls1byc6r5cg52hcw";
> +
> +  doCheck = false;

Why is this disabled? Please add a comment.

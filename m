From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] complete-alias: init at 1.10.0
Date: Wed, 30 Jun 2021 00:43:51 +0000
Message-ID: <128551.rc661052956@nixpkgs.nixlore.dev>
In-Reply-To: <128551.patch.a619e1bdd2bc@nixpkgs.nixlore.dev>
References: <128551@nixpkgs.nixlore.dev> <128551.patch.a619e1bdd2bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128551#discussion_r661052956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/complete-alias/default.nix b/pkgs/tools/misc/complete-alias/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1s0prdnmb2qnzc8d7ddldzqa53yc10qq0lbgx2l9dzmz8pdwylyc";
> +  };
> +
> +  buildPhase = ''
> +    # required for the patchShebangs setup hook
> +    chmod a+x complete_alias

This is the same as +x, right?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codon: init at 0.15.5
Date: Sat, 01 Apr 2023 22:53:14 +0000
Message-ID: <224257.rc1155193297@nixpkgs.nixlore.dev>
In-Reply-To: <224257.patch.4c49c7077253@nixpkgs.nixlore.dev>
References: <224257@nixpkgs.nixlore.dev> <224257.patch.4c49c7077253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224257#discussion_r1155193297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/codon/default.nix b/pkgs/development/compilers/codon/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +        perl
> +        python3
> +      ];
> +
> +      dontBuild = true;
> +
> +      preConfigure = ''
> +        cmakeFlagsArray+=(

Please use cmakeFlags

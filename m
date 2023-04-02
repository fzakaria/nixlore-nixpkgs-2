From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codon: init at 0.15.5
Date: Sun, 02 Apr 2023 07:16:26 +0000
Message-ID: <224257.rc1155255832@nixpkgs.nixlore.dev>
In-Reply-To: <224257.rc1155193309@nixpkgs.nixlore.dev>
References: <224257@nixpkgs.nixlore.dev> <224257.rc1155193309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224257#discussion_r1155255832
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/codon/default.nix b/pkgs/development/compilers/codon/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +      ];
> +    };
> +
> +  codon-deps = stdenv.mkDerivation
> +    {
> +      name = "codon-deps-${version}.tar.gz";
> +
> +      inherit src;

It's not clear that it's an archive, then. Also, you probably meant `pname` there.

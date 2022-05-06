From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python pandoc-xnos
Date: Fri, 06 May 2022 16:40:06 +0000
Message-ID: <164328.rc866997931@nixpkgs.nixlore.dev>
In-Reply-To: <164328.rc859944874@nixpkgs.nixlore.dev>
References: <164328@nixpkgs.nixlore.dev> <164328.rc859944874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164328#discussion_r866997931
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pandoc-secnos/default.nix b/pkgs/tools/misc/pandoc-secnos/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchgit {
> +    # FIXME: after PR to fix manifest accepted upstream, go back to upstream
> +    # owner = "tomduck";
> +    # repo = pname;
> +    url = "https://github.com/ppenguin/pandoc-secnos.git";
> +    rev = "165ee1f4c1208636254392335d34934dc50d273e";
> +    sha256 = "sha256-5VgEq5NeKRexPLJyQ8Uwj3vfnN9LUGoVIUUMiaWzyxw=";
> +  };

done

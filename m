From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lustre-v6: init at 6.103.3
Date: Thu, 30 Sep 2021 06:00:24 +0000
Message-ID: <139755.rc719081989@nixpkgs.nixlore.dev>
In-Reply-To: <139755.r767424079@nixpkgs.nixlore.dev>
References: <139755@nixpkgs.nixlore.dev> <139755.r767424079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139755#discussion_r719081989
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ledit/default.nix b/pkgs/development/ocaml-modules/ledit/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchzip {
> +    url = "http://pauillac.inria.fr/~ddr/ledit/distrib/src/ledit-2.04.tgz";
> +    sha512 = "16vlv6rcsddwrvsqqiwxdfv5rxvblhrx0k84g7pjibi0an241yx8aqf8cj4f4sgl5xfs3frqrdf12zqwjf2h4jvk8jyhyar8n0nj3g0";
> +  };
> +
> +  preBuild = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/lib

Is this line needed? Nothing is put in this `lib/` directory.

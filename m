From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.phylogenetics: unstable-2020-11-23 -> 0.0.0
Date: Fri, 12 Nov 2021 13:04:06 +0000
Message-ID: <145553.rc748270725@nixpkgs.nixlore.dev>
In-Reply-To: <145553.patch.3507b39d9226@nixpkgs.nixlore.dev>
References: <145553@nixpkgs.nixlore.dev> <145553.patch.3507b39d9226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145553#discussion_r748270725
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/phylogenetics/default.nix b/pkgs/development/ocaml-modules/phylogenetics/default.nix
> @@ -1,30 +1,38 @@
> [...]
>    src = fetchFromGitHub {
>      owner  = "biocaml";
>      repo   = pname;
> -    rev    = "e6e10efa0a3a8fd61bf4ab69e91a09549cc1ded6";
> -    sha256 = "0pmypzp0rvlpzm8zpbcfkphwnhrpyfwfv44kshvx2f8nslmksh8c";
> +    rev    = "v${version}";
> +    sha256 = "sha256:0h7ik1zcl10259zn3bh4gj7ax0xdxc4jm6ph9y4i3q9z09g1m2g1";
>    };

Please use the released source code: https://github.com/biocaml/phylogenetics/releases/download/v0.0.0/phylogenetics-0.0.0.tbz
In particular, it includes correct version information.

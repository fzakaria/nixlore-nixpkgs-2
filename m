From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.mrmime: init 0.5.0
Date: Tue, 26 Oct 2021 12:00:54 +0000
Message-ID: <142950.rc736461842@nixpkgs.nixlore.dev>
In-Reply-To: <142950.patch.3808b5bbe0d6@nixpkgs.nixlore.dev>
References: <142950@nixpkgs.nixlore.dev> <142950.patch.3808b5bbe0d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142950#discussion_r736461842
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mrmime/default.nix b/pkgs/development/ocaml-modules/mrmime/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mirage";
> +    repo = "mrmime";
> +    rev = "v${version}";
> +    sha256 = "05s5kpj6dbydwqrvwb0a7bf6cjan5gfvl3p24kqaxwcpg1snrf8i";
> +  };

Please download the released archive from <https://github.com/mirage/mrmime/releases/download/v0.5.0/mrmime-v0.5.0.tbz>. In particular, it includes correct version information (can be checked running `ocamlfind list`).

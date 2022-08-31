From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.plotkicadsch: init at 0.9
Date: Wed, 31 Aug 2022 01:25:38 +0000
Message-ID: <189045.rc959059468@nixpkgs.nixlore.dev>
In-Reply-To: <189045.patch.12756f54134a@nixpkgs.nixlore.dev>
References: <189045@nixpkgs.nixlore.dev> <189045.patch.12756f54134a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189045#discussion_r959059468
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/kicadsch/default.nix b/pkgs/development/ocaml-modules/kicadsch/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "jnavila";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-6uz8+wDjaqxJ5DCTQZsIsN1wgzsbvPAZrVOec+47M6M=";
> +  };
> +

```suggestion
      minimalOCamlVersion = "4.07";
```

https://github.com/jnavila/plotkicadsch/blob/master/kicadsch.opam#L22

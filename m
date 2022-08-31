From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.plotkicadsch: init at 0.9
Date: Wed, 31 Aug 2022 20:54:20 +0000
Message-ID: <189045.rc960017552@nixpkgs.nixlore.dev>
In-Reply-To: <189045.patch.12756f54134a@nixpkgs.nixlore.dev>
References: <189045@nixpkgs.nixlore.dev> <189045.patch.12756f54134a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189045#discussion_r960017552
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/kicadsch/default.nix b/pkgs/development/ocaml-modules/kicadsch/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/jnavila/plotkicadsch/releases/download/v${version}/plotkicadsch-${version}.tbz";
> +    sha256 = "sha256-B+vnEPyd3SUzviTdNoyvYk0p7Hrg/XTJm8KxsY8A4jQ=";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/jnavila/plotkicadsch";
> +    description = "Library for exporting Kicad Sch files to SVG pictures";

```suggestion
    description = "OCaml library for exporting Kicad Sch files to SVG pictures";
    homepage = "https://github.com/jnavila/plotkicadsch";
```

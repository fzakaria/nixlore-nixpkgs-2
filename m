From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.plotkicadsch: init at 0.9
Date: Wed, 31 Aug 2022 01:42:20 +0000
Message-ID: <189045.rc959065699@nixpkgs.nixlore.dev>
In-Reply-To: <189045.rc959063855@nixpkgs.nixlore.dev>
References: <189045@nixpkgs.nixlore.dev> <189045.rc959063855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189045#discussion_r959065699
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/kicadsch/default.nix b/pkgs/development/ocaml-modules/kicadsch/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "kicadsch";
> +  version = "0.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jnavila";
> +    repo = pname;

Also notice `plotkicadsch` has .tbz release file:

https://github.com/jnavila/plotkicadsch/releases/download/v0.9.0/plotkicadsch-0.9.0.tbz

(This is useful in fixing version in META file)

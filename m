From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.junit: init 2.0.2
Date: Tue, 01 Jun 2021 14:18:06 +0000
Message-ID: <125218.rc643146599@nixpkgs.nixlore.dev>
In-Reply-To: <125218.r673131009@nixpkgs.nixlore.dev>
References: <125218@nixpkgs.nixlore.dev> <125218.r673131009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125218#discussion_r643146599
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/junit/shared.nix b/pkgs/development/ocaml-modules/junit/shared.nix
> @@ -0,0 +1,18 @@
> [...]
> +    repo = "ocaml-junit";
> +    rev = version;
> +    sha256 = "sha256-QbcHGjZGlcGfzGdINLOCNcGZCxxqjVpouAnmrP4/VbE=";
> +  };
> +
> +  meta = with lib; {
> +    description = "ocaml-junit is an OCaml package for the creation of JUnit XML reports, proving a typed API to produce valid reports acceptable to Jenkins, comes with packages supporting OUnit and Alcotest.";
> +    license = licenses.gpl2;

Use one of the clearer updates `gpl2Only` or `gpl2Plus` (“GPL 2 or any later version”).

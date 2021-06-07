From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.tls: 0.13.1 -> 0.13.2
Date: Mon, 07 Jun 2021 13:05:25 +0000
Message-ID: <125882.rc646568529@nixpkgs.nixlore.dev>
In-Reply-To: <125882.patch.fd41faaabef7@nixpkgs.nixlore.dev>
References: <125882@nixpkgs.nixlore.dev> <125882.patch.fd41faaabef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125882#discussion_r646568529
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tls/default.nix b/pkgs/development/ocaml-modules/tls/default.nix
> @@ -4,25 +4,43 @@
> [...]
>    };
>  
> +  minimumOCamlVersion = "4.08";
>    useDune2 = true;
>  
>    doCheck = true;
> -  checkInputs = [ cstruct-unix ounit2 alcotest ];
> +  checkInputs = [

Needs `randomconv` as well now, apparently.

<https://github.com/mirleft/ocaml-tls/compare/v0.13.1...v0.13.2#diff-4e4385427f3692f3a121bc8d987899d17f5a6090784b51f47b76423cfbd4a358R39>

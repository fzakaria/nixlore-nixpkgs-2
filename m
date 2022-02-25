From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: Move dune, ocaml and findlib to nativeBuildInputs
Date: Fri, 25 Feb 2022 06:53:10 +0000
Message-ID: <161111.rc814516620@nixpkgs.nixlore.dev>
In-Reply-To: <161111.rc814245659@nixpkgs.nixlore.dev>
References: <161111@nixpkgs.nixlore.dev> <161111.rc814245659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161111#discussion_r814516620
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-bits/default.nix b/pkgs/development/coq-modules/coq-bits/default.nix
> @@ -22,7 +22,7 @@ with lib; mkCoqDerivation {
>      };
>    };
>  
> -  propagatedBuildInputs = [ mathcomp.algebra ];
> +  propagatedBuildInputs = [ mathcomp.algebra mathcomp.ssreflect mathcomp.fingroup ];

Yes, I can't build the package without it. But I have now moved them to `extraBuildInputs` instead

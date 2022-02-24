From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: Move dune, ocaml and findlib to nativeBuildInputs
Date: Thu, 24 Feb 2022 20:31:24 +0000
Message-ID: <161111.rc814245659@nixpkgs.nixlore.dev>
In-Reply-To: <161111.patch.7e20e9039e7f@nixpkgs.nixlore.dev>
References: <161111@nixpkgs.nixlore.dev> <161111.patch.7e20e9039e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161111#discussion_r814245659
X-GitHub-Login: vbgl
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

Is this change related to the purpose of this PR?

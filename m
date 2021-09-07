From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp-analysis: 0.3.9 -> 0.3.10
Date: Tue, 07 Sep 2021 16:49:03 +0000
Message-ID: <136938.rc703675870@nixpkgs.nixlore.dev>
In-Reply-To: <136938.rc703162481@nixpkgs.nixlore.dev>
References: <136938@nixpkgs.nixlore.dev> <136938.rc703162481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136938#discussion_r703675870
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
> @@ -35,8 +36,7 @@ let mca = mkCoqDerivation {
>    };
>  }; in
>  mca.overrideAttrs (o:
> -  let ext = { propagatedBuildInputs = o.propagatedBuildInputs
> -                                      ++ [ hierarchy-builder ]; };
> +  let ext = { propagatedBuildInputs = o.propagatedBuildInputs ++ [ hierarchy-builder ]; };

Sure, just wasn't sure what the newline was there for.

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp-analysis: 0.3.9 -> 0.3.10
Date: Tue, 07 Sep 2021 04:11:49 +0000
Message-ID: <136938.rc703162481@nixpkgs.nixlore.dev>
In-Reply-To: <136938.patch.714c90ee5f04@nixpkgs.nixlore.dev>
References: <136938@nixpkgs.nixlore.dev> <136938.patch.714c90ee5f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136938#discussion_r703162481
X-GitHub-Login: AndersonTorres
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

Does it respect the magic 80-line limit? If not, there is no reason to merge the lines IMHO.

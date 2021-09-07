From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp-analysis: 0.3.9 -> 0.3.10
Date: Tue, 07 Sep 2021 16:50:13 +0000
Message-ID: <136938.rc703676637@nixpkgs.nixlore.dev>
In-Reply-To: <136938.rc703162203@nixpkgs.nixlore.dev>
References: <136938@nixpkgs.nixlore.dev> <136938.rc703162203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136938#discussion_r703676637
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
> @@ -8,6 +8,7 @@ let mca = mkCoqDerivation {
>    pname = "analysis";
>    owner = "math-comp";
>  
> +  release."0.3.10".sha256 = "sha256-FBH2c8QRibq5Ycw/ieB8mZl0fDiPrYdIzZ6W/A3pIhI=";

According to `git log`, the convention for `coqPackages` is what I have in the PR. It is understood that for this package set, old versions are not discarded.

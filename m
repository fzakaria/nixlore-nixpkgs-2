From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp-analysis: 0.3.9 -> 0.3.10
Date: Tue, 07 Sep 2021 04:10:54 +0000
Message-ID: <136938.rc703162203@nixpkgs.nixlore.dev>
In-Reply-To: <136938.patch.714c90ee5f04@nixpkgs.nixlore.dev>
References: <136938@nixpkgs.nixlore.dev> <136938.patch.714c90ee5f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136938#discussion_r703162203
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
> @@ -8,6 +8,7 @@ let mca = mkCoqDerivation {
>    pname = "analysis";
>    owner = "math-comp";
>  
> +  release."0.3.10".sha256 = "sha256-FBH2c8QRibq5Ycw/ieB8mZl0fDiPrYdIzZ6W/A3pIhI=";

If the old version is not deleted, the commit message's "title" should be `coqPackages.mathcomp-analysis: init at 0.3.10`, with some explanation such as "including the new version along the older one".

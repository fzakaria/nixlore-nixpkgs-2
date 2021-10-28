From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp: 1.12.0 -> 1.13.0
Date: Thu, 28 Oct 2021 17:57:18 +0000
Message-ID: <143390.rc738626867@nixpkgs.nixlore.dev>
In-Reply-To: <143390.patch.d1f0001e8737@nixpkgs.nixlore.dev>
References: <143390@nixpkgs.nixlore.dev> <143390.patch.d1f0001e8737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143390#discussion_r738626867
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-abel/default.nix b/pkgs/development/coq-modules/mathcomp-abel/default.nix
> @@ -6,13 +6,17 @@ mkCoqDerivation {
> [...]
>    owner = "math-comp";
>  
> -  release."1.0.0".sha256 = "190jd8hb8anqsvr9ysr514pm5sh8qhw4030ddykvwxx9d9q6rbp3";
> -
>    inherit version;
>    defaultVersion = with lib; with versions; switch [ coq.version mathcomp.version ]  [
> -      { cases = [ (range "8.10" "8.13") (range "1.11.0" "1.12.0") ]; out = "1.0.0"; }
> +      # { cases = [ (range "8.10" "8.14") (range "1.12.0" "1.13.0") ]; out = "1.2.0"; }

woops, I need to update this...

From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coqPackages.mathcomp: 1.13.0 -> 1.14.0
Date: Thu, 27 Jan 2022 23:45:38 +0000
Message-ID: <157033.rc794092413@nixpkgs.nixlore.dev>
In-Reply-To: <157033.patch.a7aea02b42f0@nixpkgs.nixlore.dev>
References: <157033@nixpkgs.nixlore.dev> <157033.patch.a7aea02b42f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157033#discussion_r794092413
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/multinomials/default.nix b/pkgs/development/coq-modules/multinomials/default.nix
> @@ -9,14 +9,15 @@ with lib; mkCoqDerivation {
>  
>    inherit version;
>    defaultVersion =  with versions; switch [ coq.version mathcomp.version ] [
> -      { cases = [ (range "8.10" "8.14") (isGe "1.12.0") ];      out = "1.5.4"; }
> +      { cases = [ (range "8.10" "8.15") (isGe "1.12.0") ];      out = "1.5.5"; }

same

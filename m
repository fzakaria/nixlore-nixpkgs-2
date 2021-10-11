From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq_8_14: init at 8.14+rc1
Date: Mon, 11 Oct 2021 15:21:45 +0000
Message-ID: <138274.rc726214275@nixpkgs.nixlore.dev>
In-Reply-To: <138274.r776398307@nixpkgs.nixlore.dev>
References: <138274@nixpkgs.nixlore.dev> <138274.r776398307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138274#discussion_r726214275
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coqeal/default.nix b/pkgs/development/coq-modules/coqeal/default.nix
> @@ -7,10 +7,10 @@ with lib; mkCoqDerivation {
>    owner = "CoqEAL";
>    inherit version;
>    defaultVersion = with versions; switch [ coq.version mathcomp.version ]  [
> -      { cases = [ (isGe "8.10") "1.12.0" ]; out = "1.0.6"; }
> -      { cases = [ (isGe "8.10") (range "1.11.0" "1.12.0") ]; out = "1.0.5"; }
> -      { cases = [ (isGe "8.7") "1.11.0" ]; out = "1.0.4"; }
> -      { cases = [ (isGe "8.7") "1.10.0" ]; out = "1.0.3"; }
> +      { cases = [ (range "8.10" "8.13") "1.12.0" ]; out = "1.0.6"; }

CoqEAL 1.0.6 works fine with Coq 8.14

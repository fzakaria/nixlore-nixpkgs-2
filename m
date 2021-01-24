From: "r-k-b" <r-k-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: add updateScript
Date: Sun, 24 Jan 2021 00:04:54 +0000
Message-ID: <110562.rc563215479@nixpkgs.nixlore.dev>
In-Reply-To: <110562.rc563147350@nixpkgs.nixlore.dev>
References: <110562@nixpkgs.nixlore.dev> <110562.rc563147350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110562#discussion_r563215479
X-GitHub-Login: r-k-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -35,10 +36,11 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> -    description = "Fast, easy and reliable testing for anything that runs in a browser";
> +    description =
> +      "Fast, easy and reliable testing for anything that runs in a browser";

No worries, I've [redone the style commit](https://github.com/NixOS/nixpkgs/compare/4bff8bc4535c7639759113612aeb0bed9d5b1b51..758337b0d8e07987745e687b940d4fe5c6a13117) to keep it on one line.

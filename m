From: "r-k-b" <r-k-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: add updateScript
Date: Sat, 23 Jan 2021 22:52:59 +0000
Message-ID: <110562.rc563209338@nixpkgs.nixlore.dev>
In-Reply-To: <110562.rc563147350@nixpkgs.nixlore.dev>
References: <110562@nixpkgs.nixlore.dev> <110562.rc563147350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110562#discussion_r563209338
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

nixfmt undoes the single-line version, maybe because it's wider than 80 characters.
I'd prefer to keep the formatting consistent with nixfmt, and use the multiline version; is there any official advice for or against using nixfmt in nixpkgs?

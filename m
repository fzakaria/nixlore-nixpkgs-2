From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: add updateScript
Date: Sat, 23 Jan 2021 23:32:34 +0000
Message-ID: <110562.rc563212761@nixpkgs.nixlore.dev>
In-Reply-To: <110562.rc563147350@nixpkgs.nixlore.dev>
References: <110562@nixpkgs.nixlore.dev> <110562.rc563147350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110562#discussion_r563212761
X-GitHub-Login: SuperSandro2000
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

> nixfmt undoes the single-line version, maybe because it's wider than 80 characters.

I don't agree with 80 characters line hard limit. This just adds useless new lines and updates should not really reformat everything because a formatter did it.

> I'd prefer to keep the formatting consistent with nixfmt

There is generally nothing wrong with this but some changes it does like the on above just make the code harder to read.

> is there any official advice for or against using nixfmt in nixpkgs?

Generally it is good to use but it also does weird things like this. I would suggest to use nixpkgs-fmt but it has its flaws, too.

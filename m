From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] textadept:11.4 -> 12.0
Date: Sun, 05 Feb 2023 17:32:51 +0000
Message-ID: <214780.rc1096751887@nixpkgs.nixlore.dev>
In-Reply-To: <214780.patch.627cf54a8296@nixpkgs.nixlore.dev>
References: <214780@nixpkgs.nixlore.dev> <214780.patch.627cf54a8296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214780#discussion_r1096751887
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1487,7 +1487,8 @@ mapAliases ({
>    tex-gyre-pagella-math = throw "'tex-gyre-pagella-math' has been renamed to/replaced by 'tex-gyre-math.pagella'"; # Converted to throw 2022-02-22
>    tex-gyre-schola-math = throw "'tex-gyre-schola-math' has been renamed to/replaced by 'tex-gyre-math.schola'"; # Converted to throw 2022-02-22
>    tex-gyre-termes-math = throw "'tex-gyre-termes-math' has been renamed to/replaced by 'tex-gyre-math.termes'"; # Converted to throw 2022-02-22
> -  textadept11 = textadept; # Added 2022-06-07
> +  textadept11 = throw "textadept11 has been removed. Please use textadept12 instead"; # Added 2022-12-23 TODO: UPDATE THE DATE
> +  textadept12 = textadept; # Added 2022-12-23 TODO: UPDATE THE DATE

If we give up on keeping even the previous version, maybe _not_ add `textadept12` alias? `textadept11` alias was added when dropping the 10/11 two-versions support.

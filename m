From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procmail: 3.22 -> 3.24
Date: Sat, 01 Oct 2022 21:08:17 +0000
Message-ID: <189522.rc985144936@nixpkgs.nixlore.dev>
In-Reply-To: <189522.rc962325842@nixpkgs.nixlore.dev>
References: <189522@nixpkgs.nixlore.dev> <189522.rc962325842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189522#discussion_r985144936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/procmail/default.nix b/pkgs/applications/misc/procmail/default.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "Mail processing and filtering utility";
> -    homepage = "http://www.procmail.org/";
> +    homepage = "https://github.com/BuGlessRB/procmail";

> The package providing sendmail should be there during build time.

Is there a reason in the program for that? Does it even matter what sendmail we are using or is there a good implementation that works in almost all use cases.

Other than this I think this is good to go if this is the new procmail authorative source.

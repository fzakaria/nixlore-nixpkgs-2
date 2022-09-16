From: "haskelious" <haskelious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procmail: 3.22 -> 3.24
Date: Fri, 16 Sep 2022 21:13:26 +0000
Message-ID: <189522.rc973395789@nixpkgs.nixlore.dev>
In-Reply-To: <189522.rc962325842@nixpkgs.nixlore.dev>
References: <189522@nixpkgs.nixlore.dev> <189522.rc962325842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189522#discussion_r973395789
X-GitHub-Login: haskelious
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

@SuperSandro2000 The package providing sendmail should be there during build time. So is the code correct as-is? What other modifications should I include for this package?

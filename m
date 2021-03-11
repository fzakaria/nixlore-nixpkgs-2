From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dblatex: 0.3.11 -> 0.3.12
Date: Thu, 11 Mar 2021 19:23:37 +0000
Message-ID: <114943.rc592656873@nixpkgs.nixlore.dev>
In-Reply-To: <114943.rc586409399@nixpkgs.nixlore.dev>
References: <114943@nixpkgs.nixlore.dev> <114943.rc586409399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114943#discussion_r592656873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/dblatex/default.nix b/pkgs/tools/typesetting/tex/dblatex/default.nix
> @@ -21,14 +21,15 @@ assert enableAllFeatures ->
> [...]
> +  pname = "dblatex";
> +  version = "0.3.12";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/dblatex/${name}.tar.bz2";
> -    sha256 = "0rp1bc2lgisigscq1i7zxfd2qdaxxxld6khbcxss4pq7fpi9fzkv";
> +    url = "mirror://sourceforge/dblatex/${pname}3-${version}.tar.bz2";
> +    sha256 = "0yd09nypswy3q4scri1dg7dr99d7gd6r2dwx0xm81l9f4y32gs0n";

> Different mirrors serving different contents, maybe?

Probably or I got some html file because the mirror did not have the archive. Now it builds.

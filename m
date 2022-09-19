From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.50.0 -> 0.51.2
Date: Mon, 19 Sep 2022 21:28:53 +0000
Message-ID: <191958.rc974704950@nixpkgs.nixlore.dev>
In-Reply-To: <191958.patch.84116f6fe4c5@nixpkgs.nixlore.dev>
References: <191958@nixpkgs.nixlore.dev> <191958.patch.84116f6fe4c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191958#discussion_r974704950
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -32,8 +32,8 @@ stdenv.mkDerivation (rec {
>        googletest = fetchFromGitHub {
>          owner = "google";
>          repo = "googletest";
> -        rev = "release-1.10.0";
> -        sha256 = "1zbmab9295scgg4z2vclgfgjchfjailjnvzc6f5x9jvlsdi3dpwz";
> +        rev = "release-1.11.0";

I lack context here, so bear with me.
`googletest` [recommends](https://github.com/google/googletest/) to stick to HEAD.
Is there a particular reason for this version?
Is there a reason `googletest` package is not part of nixpkgs?
In case ponyc needs to be tied to a specific version would be nice to document from where this information comes from, file + exact line and relevant comment.

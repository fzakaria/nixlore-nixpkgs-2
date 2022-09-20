From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.50.0 -> 0.51.2
Date: Tue, 20 Sep 2022 02:59:56 +0000
Message-ID: <191958.rc974841749@nixpkgs.nixlore.dev>
In-Reply-To: <191958.rc974704950@nixpkgs.nixlore.dev>
References: <191958@nixpkgs.nixlore.dev> <191958.rc974704950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191958#discussion_r974841749
X-GitHub-Login: redvers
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

The information you seek is in lib/CMakeLists.txt

https://github.com/ponylang/ponyc/blob/ffa177c524771d476d5486825f9d3fc63f90769f/lib/CMakeLists.txt#L43-L46

The values are hard-coded into the build-system.

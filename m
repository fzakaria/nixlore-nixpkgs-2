From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.50.0 -> 0.51.2
Date: Tue, 20 Sep 2022 03:01:49 +0000
Message-ID: <191958.rc974842504@nixpkgs.nixlore.dev>
In-Reply-To: <191958.rc974704950@nixpkgs.nixlore.dev>
References: <191958@nixpkgs.nixlore.dev> <191958.rc974704950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191958#discussion_r974842504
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

Thank you for the review. I did try a number of times to use the version of googletest that's in nixpkgs and failed miserably.  It seems to be very tightly coupled and after fighting it for a few days I didn't consider it worth the effort and potentially diverge from the versions used by every other distribution build.

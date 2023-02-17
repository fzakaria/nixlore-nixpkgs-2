From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: drop remove unnecessary env var
Date: Fri, 17 Feb 2023 10:41:27 +0000
Message-ID: <210993.rc1109607285@nixpkgs.nixlore.dev>
In-Reply-To: <210993.rc1095755145@nixpkgs.nixlore.dev>
References: <210993@nixpkgs.nixlore.dev> <210993.rc1095755145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210993#discussion_r1109607285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -125,11 +126,6 @@ _eval() {
>  ######################################################################
>  # Logging.
>  
> -# Obsolete.
> -stopNest() { true; }
> -header() { echo "$1"; }
> -closeNest() { true; }

I have strong doubts that those warnings inside of the build logs would have been noticed.

nixpkgs-mozilla is not that well maintained and after two weeks you're pretty straight forward fix was not merged.

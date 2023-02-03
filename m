From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: drop remove unnecessary env var
Date: Fri, 03 Feb 2023 12:47:56 +0000
Message-ID: <210993.rc1095763624@nixpkgs.nixlore.dev>
In-Reply-To: <210993.rc1095755145@nixpkgs.nixlore.dev>
References: <210993@nixpkgs.nixlore.dev> <210993.rc1095755145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210993#discussion_r1095763624
X-GitHub-Login: ncfavier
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

Even without knowing, you can't assume that something is *not* used, if it's been exposed for some time (sadly). You never know how things bubble their way up from the entrails of nixpkgs to cargo-culted code snippets.

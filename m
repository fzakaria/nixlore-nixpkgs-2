From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: convert patchPhase to postPatch
Date: Sun, 11 Sep 2022 19:23:33 +0000
Message-ID: <190790.rc967876580@nixpkgs.nixlore.dev>
In-Reply-To: <190790.r1103344404@nixpkgs.nixlore.dev>
References: <190790@nixpkgs.nixlore.dev> <190790.r1103344404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190790#discussion_r967876580
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quickfix/disableUnitTests.patch b/pkgs/development/libraries/quickfix/disableUnitTests.patch
> @@ -1,5 +1,5 @@
> -diff -u -r source-baseline-patchPhase/configure.ac source/configure.ac
> ---- source-baseline-patchPhase/configure.ac	1970-01-01 00:00:01.000000000 +0000
> +diff -u -r source-baseline-postPatch/configure.ac source/configure.ac

This patch will certainly stop applying.

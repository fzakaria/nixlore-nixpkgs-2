From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog: reformat expression arguments, and comment about fmt_9
Date: Fri, 30 Jun 2023 13:48:19 +0000
Message-ID: <240714.rc1247887330@nixpkgs.nixlore.dev>
In-Reply-To: <240714.rc1247881822@nixpkgs.nixlore.dev>
References: <240714@nixpkgs.nixlore.dev> <240714.rc1247881822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240714#discussion_r1247887330
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spdlog/default.nix b/pkgs/development/libraries/spdlog/default.nix
> @@ -1,4 +1,12 @@
> [...]
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, fetchpatch
> +, cmake
> +# Although we include upstream patches that fix compilation with fmt_10, we
> +# still use fmt_9 because this dependency is propagated, and many of spdlog's
> +# dependencies don't support fmt_9 yet.

> reverse dependencies? dependees?

You are correct, thanks!

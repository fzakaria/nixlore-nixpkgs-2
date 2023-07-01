From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog: reformat expression arguments, and comment about fmt_9
Date: Sat, 01 Jul 2023 14:00:14 +0000
Message-ID: <240730.rc1248850672@nixpkgs.nixlore.dev>
In-Reply-To: <240730.patch.48c25dcaf2de@nixpkgs.nixlore.dev>
References: <240730@nixpkgs.nixlore.dev> <240730.patch.48c25dcaf2de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240730#discussion_r1248850672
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
> +# reverse dependencies don't support fmt_9 yet.

Pushed a fix to this:

```suggestion
# reverse dependencies don't support fmt_10 yet.
```

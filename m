From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-oracle: init at 21
Date: Sat, 07 Oct 2023 22:16:21 +0000
Message-ID: <259639.rc1349581385@nixpkgs.nixlore.dev>
In-Reply-To: <259639.rc1349581218@nixpkgs.nixlore.dev>
References: <259639@nixpkgs.nixlore.dev> <259639.rc1349581218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259639#discussion_r1349581385
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
> @@ -0,0 +1,11 @@
> [...]
> +, stdenv
> +, callPackage
> +, fetchurl
> +}:
> +
> +{
> +
> +  buildGraalvm = callPackage ./buildGraalvm.nix;

hum, I thought it was not a good idea because it's not a community-edition graalvm, so this buildGraalvm function can be used for both and should be more generic, WDYT?

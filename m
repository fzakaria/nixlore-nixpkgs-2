From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jruby: 9.3.9.0 -> 9.4.3.0
Date: Sun, 11 Jun 2023 20:46:56 +0000
Message-ID: <237187.rc1225922060@nixpkgs.nixlore.dev>
In-Reply-To: <237187.patch.671243193cf6@nixpkgs.nixlore.dev>
References: <237187@nixpkgs.nixlore.dev> <237187.patch.671243193cf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237187#discussion_r1225922060
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
> @@ -1,27 +1,28 @@
> -{ lib, stdenv, callPackage, fetchurl, makeWrapper, jre }:
> +{ lib, stdenv, callPackage, fetchurl, makeBinaryWrapper, jre }:
>  
>  let
>  # The version number here is whatever is reported by the RUBY_VERSION string
> -rubyVersion = callPackage ../ruby/ruby-version.nix {} "2" "5" "7" "";
> +rubyVersion = callPackage ../ruby/ruby-version.nix {} "3" "1" "4" "";
>  jruby = stdenv.mkDerivation rec {



Hi!

I added a non-blocking comment, feel free to implement it if you want, if not, just let me know and I'll merge this immediately.

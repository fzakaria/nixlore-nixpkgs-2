From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Apache Kafka upgrade to 3.x
Date: Fri, 14 Oct 2022 19:53:44 +0000
Message-ID: <185169.rc996090250@nixpkgs.nixlore.dev>
In-Reply-To: <185169.rc950370486@nixpkgs.nixlore.dev>
References: <185169@nixpkgs.nixlore.dev> <185169.rc950370486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185169#discussion_r996090250
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
> @@ -1,22 +1,35 @@
> -{ lib, stdenv, fetchurl, jdk8_headless, jdk11_headless, makeWrapper, bash, coreutils, gnugrep, gnused, ps,
> +{ lib, stdenv, fetchurl, jdk17_headless, jdk11_headless, makeWrapper, bash, coreutils, gnugrep, gnused, ps,
>    majorVersion ? "1.0" }:
>  
>  let
> -  jre8 = jdk8_headless;
>    jre11 = jdk11_headless;
> +  jre   = jdk17_headless;

ok, removed.

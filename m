From: "hmac" <hmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codeql: 2.5.9 -> 2.6.2, support darwin
Date: Mon, 04 Oct 2021 08:52:44 +0000
Message-ID: <136592.rc721164632@nixpkgs.nixlore.dev>
In-Reply-To: <136592.rc720596708@nixpkgs.nixlore.dev>
References: <136592@nixpkgs.nixlore.dev> <136592.rc720596708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136592#discussion_r721164632
X-GitHub-Login: hmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
> @@ -1,26 +1,18 @@
> [...]
> -}:
> +{ lib, stdenv, fetchzip, zlib, xorg, freetype, alsa-lib, jdk11, curl, lttng-ust
> +, autoPatchelfHook }:
>  
>  stdenv.mkDerivation rec {
>    pname = "codeql";
> -  version = "2.5.9";
> +  version = "2.6.0";

I've bumped this to 2.6.2.

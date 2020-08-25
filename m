From: "bobismijnnaam" <bobismijnnaam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspectj: 1.5.2 -> 1.9.6
Date: Tue, 25 Aug 2020 07:57:10 +0000
Message-ID: <96209.rc476251116@nixpkgs.nixlore.dev>
In-Reply-To: <96209.rc476193004@nixpkgs.nixlore.dev>
References: <96209@nixpkgs.nixlore.dev> <96209.rc476193004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96209#discussion_r476251116
X-GitHub-Login: bobismijnnaam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/aspectj/default.nix b/pkgs/development/compilers/aspectj/default.nix
> @@ -1,12 +1,14 @@
>  {stdenv, fetchurl, jre}:
>  
>  stdenv.mkDerivation rec {
> -  name = "aspectj-1.5.2";
> +  pname = "aspectj";
> +  version = "1.9.6";
> +  versionSnakeCase = builtins.replaceStrings ["."] ["_"] version;

I have applied the suggestion.

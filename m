From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcaudiolib: 1.1 -> 1.2
Date: Thu, 14 Jul 2022 02:29:25 +0000
Message-ID: <180863.rc920696405@nixpkgs.nixlore.dev>
In-Reply-To: <180863.rc918177630@nixpkgs.nixlore.dev>
References: <180863@nixpkgs.nixlore.dev> <180863.rc918177630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180863#discussion_r920696405
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pcaudiolib/default.nix b/pkgs/development/libraries/pcaudiolib/default.nix
> @@ -1,33 +1,53 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "espeak-ng";
> -    repo = "pcaudiolib";
> -    rev = version;
> -    sha256 = "0c55hlqqh0m7bcb3nlgv1s4a22s5bgczr1cakjh3767rjb10khi0";
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;
> +    hash = "sha256-ZG/HBk5DHaZP/H3M01vDr3M2nP9awwsPuKpwtalz3EE=";

Well, my main motivation is getting rid of `rec`. On this regard, the new `finalAttrs` format is very useful.
In my opinion I believe that your objection is is not a sufficient reason to hinder such a migration, because it can be fixed later (or even now).

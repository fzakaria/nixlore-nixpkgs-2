From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gping: 1.1 -> 0.1.6
Date: Sat, 14 Nov 2020 14:21:07 +0000
Message-ID: <103767.rc523424604@nixpkgs.nixlore.dev>
In-Reply-To: <103767.rc523404283@nixpkgs.nixlore.dev>
References: <103767@nixpkgs.nixlore.dev> <103767.rc523404283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103767#discussion_r523424604
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gping/default.nix b/pkgs/tools/networking/gping/default.nix
> @@ -1,32 +1,25 @@
> [...]
> +, fetchFromGitHub
>  }:
>  
> -python3Packages.buildPythonApplication rec {
> +rustPlatform.buildRustPackage rec {
>    pname = "gping";
> -  version = "1.1";
> +  version = "unstable-2020-11-14";

Totally agree, just wasn’t sure if it was necessary for distribution.

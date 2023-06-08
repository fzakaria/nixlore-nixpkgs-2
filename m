From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aragorn: 1.2.38 -> 1.2.41
Date: Thu, 08 Jun 2023 09:16:54 +0000
Message-ID: <236565.rc1222699558@nixpkgs.nixlore.dev>
In-Reply-To: <236565.patch.597e4e865245@nixpkgs.nixlore.dev>
References: <236565@nixpkgs.nixlore.dev> <236565.patch.597e4e865245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236565#discussion_r1222699558
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/aragorn/default.nix b/pkgs/applications/science/biology/aragorn/default.nix
> @@ -1,28 +1,52 @@
> [...]
> +{ lib
> +, stdenv
> +, fetchurl
> +, installShellFiles
> +}:
> +let
> +  man = fetchurl {
> +    url = "http://www.ansikte.se/ARAGORN/Downloads/aragorn.1";

This is not a versioned url, shall we use archive.org here?

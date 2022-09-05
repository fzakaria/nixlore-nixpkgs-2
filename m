From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 1.4.0 -> 1.4.2
Date: Mon, 05 Sep 2022 13:59:23 +0000
Message-ID: <189712.rc962937388@nixpkgs.nixlore.dev>
In-Reply-To: <189712.rc962306710@nixpkgs.nixlore.dev>
References: <189712@nixpkgs.nixlore.dev> <189712.rc962306710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189712#discussion_r962937388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -37,11 +37,10 @@ stdenv.mkDerivation rec {
> [...]
>  
>    meta = with lib; {
> -    description = "A high performance drop-in replacement for existing unix linkers";
> +    description = "A high performance drop-in replacement for existing Unix linkers";
>      homepage = "https://github.com/rui314/mold";
> -    license = lib.licenses.agpl3Plus;
> -    maintainers = with maintainers; [ nitsky ];
> -    platforms = platforms.unix;

> I have a fair share of packages which I maintain that don't have `meta.platforms` set, but I can pull their binary cache without any builds.

Unless the function defaults to meta.platforms to something like that is the case for go, rust and python.

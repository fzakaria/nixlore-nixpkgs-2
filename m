From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/top-level: init expression for haskell-updates jobset
Date: Sun, 02 May 2021 08:27:09 +0000
Message-ID: <121407.rc624654647@nixpkgs.nixlore.dev>
In-Reply-To: <121407.patch.233682cf1e5b@nixpkgs.nixlore.dev>
References: <121407@nixpkgs.nixlore.dev> <121407.patch.233682cf1e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121407#discussion_r624654647
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -158,7 +158,7 @@ let
>        name = "haskell-updates-mergeable";
>        meta = {
>          description = "Critical packages and tests for a haskell-updates merge";
> -        maintainers = [ lib.maintainers.sternenseemann ];
> +        maintainers = lib.teams.haskell.members;

Ah, good idea!

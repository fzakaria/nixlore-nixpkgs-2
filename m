From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-unstable: 2022-02-07 -> 2022-05-03
Date: Mon, 16 May 2022 06:15:03 +0000
Message-ID: <173218.rc873354148@nixpkgs.nixlore.dev>
In-Reply-To: <173218.patch.e9e0ab3a03e7@nixpkgs.nixlore.dev>
References: <173218@nixpkgs.nixlore.dev> <173218.patch.e9e0ab3a03e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173218#discussion_r873354148
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hydra/unstable.nix b/pkgs/development/tools/misc/hydra/unstable.nix
> @@ -113,57 +115,78 @@ let
>          TermSizeAny
>          TermReadKey
>          Test2Harness
> -        TestPostgreSQL
> +        TestMore
> +        (buildPerlModule {

Why not add this to perlPackages?

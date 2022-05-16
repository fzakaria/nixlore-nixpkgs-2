From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-unstable: 2022-02-07 -> 2022-05-03
Date: Mon, 16 May 2022 06:28:15 +0000
Message-ID: <173218.rc873361171@nixpkgs.nixlore.dev>
In-Reply-To: <173218.rc873354148@nixpkgs.nixlore.dev>
References: <173218@nixpkgs.nixlore.dev> <173218.rc873354148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173218#discussion_r873361171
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

I looked into this and it should be possible to use version 1.29 of the library: https://github.com/TJC/Test-postgresql/issues/40

From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-unstable: 2022-02-07 -> 2022-05-03
Date: Mon, 16 May 2022 06:16:59 +0000
Message-ID: <173218.rc873355138@nixpkgs.nixlore.dev>
In-Reply-To: <173218.rc873354148@nixpkgs.nixlore.dev>
References: <173218@nixpkgs.nixlore.dev> <173218.rc873354148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173218#discussion_r873355138
X-GitHub-Login: NickCao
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

This might be a version specifically needed by hydra? I'm not sure, maybe @grahamc can explain.

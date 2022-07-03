From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: Bracket the nested type descriptions for easier reading
Date: Sun, 03 Jul 2022 19:13:16 +0000
Message-ID: <180007.rc912526701@nixpkgs.nixlore.dev>
In-Reply-To: <180007.patch.de79316c6cc1@nixpkgs.nixlore.dev>
References: <180007@nixpkgs.nixlore.dev> <180007.patch.de79316c6cc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180007#discussion_r912526701
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -397,7 +397,7 @@ rec {
>  
>      listOf = elemType: mkOptionType rec {
>        name = "listOf";
> -      description = "list of ${elemType.description}";
> +      description = "list of (${elemType.description})";

Atomic types don't need parentheses in container-like types.

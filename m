From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: Bracket the nested type descriptions for easier reading
Date: Thu, 15 Sep 2022 16:33:24 +0000
Message-ID: <180007.rc972207721@nixpkgs.nixlore.dev>
In-Reply-To: <180007.rc912526701@nixpkgs.nixlore.dev>
References: <180007@nixpkgs.nixlore.dev> <180007.rc912526701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180007#discussion_r972207721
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

Here's a way to do it https://github.com/NixOS/nixpkgs/pull/191353
The tests show a few examples.

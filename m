From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bring back `types.functionTo`
Date: Wed, 27 Jan 2021 09:49:20 +0000
Message-ID: <110707.rc565167724@nixpkgs.nixlore.dev>
In-Reply-To: <110707.patch.e9101d4a3bc9@nixpkgs.nixlore.dev>
References: <110707@nixpkgs.nixlore.dev> <110707.patch.e9101d4a3bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110707#discussion_r565167724
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -453,6 +453,16 @@ rec {
>        functor = (defaultFunctor name) // { wrapped = elemType; };
>      };
>  
> +    functionTo = elemType: mkOptionType {

:+1: good name, leaves room for `function` with a typed input, in case that becomes relevant someday.

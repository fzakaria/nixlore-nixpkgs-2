From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Fri, 03 Jun 2022 17:19:38 +0000
Message-ID: <173568.rc889178516@nixpkgs.nixlore.dev>
In-Reply-To: <173568.patch.f979d746ad32@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev> <173568.patch.f979d746ad32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568#discussion_r889178516
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -395,10 +395,12 @@ rec {
>        merge = mergeEqualOption;
>      };
>  
> -    listOf = elemType: mkOptionType rec {
> +    # NixOS apparently has a different notion of "type" than nix(lang)
> +    # does; see discussion in GH #173568

Is this the type of comment you would like to have in your code base?
It is accusatory and it lacks real meaning. Can't even paste a URL. A few extra words could have fixed that. (and a lazy Ctrl+L Ctrl+C to copy the whole url)

(I'll shut up now, but I figured this is useful feedback for your future PRs)

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Tue, 17 Oct 2023 22:34:24 +0000
Message-ID: <239722.rc1362887615@nixpkgs.nixlore.dev>
In-Reply-To: <239722.patch.66261e996125@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev> <239722.patch.66261e996125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#discussion_r1362887615
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -687,6 +687,47 @@ rec {
>     */
>    unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [];
>  
> +  /* Check if list contains only unique elements.

```suggestion
  /* Check if list contains only unique elements. O(n^2) complexity.
```

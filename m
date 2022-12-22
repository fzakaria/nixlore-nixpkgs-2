From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: merge concatMapAttrs recursively
Date: Thu, 22 Dec 2022 02:37:23 +0000
Message-ID: <206965.rc1055031298@nixpkgs.nixlore.dev>
In-Reply-To: <206965.patch.a5d96272cb99@nixpkgs.nixlore.dev>
References: <206965@nixpkgs.nixlore.dev> <206965.patch.a5d96272cb99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206965#discussion_r1055031298
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -125,6 +125,26 @@ rec {
>    */
>    concatMapAttrs = f: flip pipe [ (mapAttrs f) attrValues (foldl' mergeAttrs { }) ];
>  
> +  /* Same as concatMapAttrs but merges the attrsets recurisvely.
> +
> +     Type:
> +       concatMapAttrs ::

```suggestion
       concatMapAttrsRecursive ::
```

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib`: Working with nested attrsets of packages
Date: Mon, 12 Jun 2023 00:34:59 +0000
Message-ID: <202517.rc1225973880@nixpkgs.nixlore.dev>
In-Reply-To: <202517.rc1224776933@nixpkgs.nixlore.dev>
References: <202517@nixpkgs.nixlore.dev> <202517.rc1224776933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202517#discussion_r1225973880
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -125,6 +125,44 @@ rec {
>    */
>    concatMapAttrs = f: flip pipe [ (mapAttrs f) attrValues (foldl' mergeAttrs { }) ];
> 
> +  /*
> +    `joinAttrsRecursive <joinPath> <upTo>` flattens nested attribute sets by

Well, it's quite a stretch, but okay.

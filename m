From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.attrsets.mergeAttrsList`: init
Date: Tue, 18 Jul 2023 16:40:39 +0000
Message-ID: <244187.rc1267040014@nixpkgs.nixlore.dev>
In-Reply-To: <244187.patch.fa503f4b921b@nixpkgs.nixlore.dev>
References: <244187@nixpkgs.nixlore.dev> <244187.patch.fa503f4b921b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244187#discussion_r1267040014
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -738,6 +738,41 @@ rec {
> [...]
> +    mergeAttrsList :: [ Attrs ] -> Attrs
> +
> +  Example:
> +    mergeAttrsList [ { a = 0; b = 1; } { c = 2; d = 3; } ]
> +    => { a = 0; b = 1; c = 2; d = 3; }
> +    mergeAttrsList [ { a = 0; } { a = 1; } ]
> +    => { a = 1; }
> +  */

The indentation of the comment is weird.
I would avoid the implied 3-indent of `/* foo` and rather go with 2-indent and `/*` on its own line.

```
  /*
    Merge a list ...
```

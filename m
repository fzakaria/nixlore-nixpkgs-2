From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.attrsets.mergeAttrsList`: init
Date: Tue, 18 Jul 2023 16:48:26 +0000
Message-ID: <244187.rc1267047954@nixpkgs.nixlore.dev>
In-Reply-To: <244187.patch.fa503f4b921b@nixpkgs.nixlore.dev>
References: <244187@nixpkgs.nixlore.dev> <244187.patch.fa503f4b921b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244187#discussion_r1267047954
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -609,6 +609,31 @@ runTests {
> [...]
> +    expected = { a = 1; };
> +  };
> +  testMergeAttrsListExampleMany =
> +    let
> +      list = genList (n:
> +        listToAttrs (genList (m:
> +          let
> +            # Integer divide n by two to create some duplicates attributes

```suggestion
            # Integer divide n by two to create duplicate attributes
```

not a small amount of duplicates.

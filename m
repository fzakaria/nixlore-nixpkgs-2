From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: auto-generate asserts and attrset library docs
Date: Thu, 08 Dec 2022 19:29:31 +0000
Message-ID: <126213.rc1043742589@nixpkgs.nixlore.dev>
In-Reply-To: <126213.patch.ac1ae0a58e4f@nixpkgs.nixlore.dev>
References: <126213@nixpkgs.nixlore.dev> <126213.patch.ac1ae0a58e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126213#discussion_r1043742589
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -48,13 +63,20 @@ rec {
> [...]
>         => { a = { b = 3; }; }
> +
> +     Type:
> +       setAttrByPath :: [String] -> Any -> AttrSet
>    */
> -  setAttrByPath = attrPath: value:
> +  setAttrByPath =
> +    # A list of strings representing the path through the nested attribute set

```suggestion
    # A list of strings representing the attribute path to set
```

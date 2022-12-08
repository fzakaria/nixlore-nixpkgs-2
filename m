From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: auto-generate asserts and attrset library docs
Date: Thu, 08 Dec 2022 19:30:24 +0000
Message-ID: <126213.rc1043743249@nixpkgs.nixlore.dev>
In-Reply-To: <126213.patch.ac1ae0a58e4f@nixpkgs.nixlore.dev>
References: <126213@nixpkgs.nixlore.dev> <126213.patch.ac1ae0a58e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126213#discussion_r1043743249
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -63,19 +85,26 @@ rec {
> [...]
>         => error: cannot find attribute `z.z'
> +
> +     Type:
> +       getAttrFromPath :: [String] -> AttrSet -> Value
>    */
> -  getAttrFromPath = attrPath:
> +  getAttrFromPath =
> +    # A list of strings representing the path through the nested attribute set `set`

```suggestion
    # A list of strings representing the attribute path to get from `set`
```

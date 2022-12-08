From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: auto-generate asserts and attrset library docs
Date: Thu, 08 Dec 2022 19:27:49 +0000
Message-ID: <126213.rc1043741145@nixpkgs.nixlore.dev>
In-Reply-To: <126213.patch.ac1ae0a58e4f@nixpkgs.nixlore.dev>
References: <126213@nixpkgs.nixlore.dev> <126213.patch.ac1ae0a58e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126213#discussion_r1043741145
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -20,13 +20,22 @@ rec {
> [...]
>    */
> -  attrByPath = attrPath: default: e:
> +  attrByPath =
> +    # A list of strings representing the path through the nested attribute set `set`
> +    attrPath:
> +    # Default value if `attrPath` does not resolve to an existing value
> +    default:
> +    # The nested attributeset to select values from

```suggestion
    # The nested attribute set to select values from
```

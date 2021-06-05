From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspell-dicts: add Dutch dictionary
Date: Sat, 05 Jun 2021 16:07:13 +0000
Message-ID: <125729.rc646007361@nixpkgs.nixlore.dev>
In-Reply-To: <125729.patch.7d042430429e@nixpkgs.nixlore.dev>
References: <125729@nixpkgs.nixlore.dev> <125729.patch.7d042430429e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125729#discussion_r646007361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -784,4 +785,39 @@ in rec {
> [...]
>      };
>    };
> +
> +  /* DUTCH */
> +
> +  nl_NL = nl_nl;
> +  nl_nl = mkDict rec {
> +    name = "hunspell-dict-nl-nl-${version}";

```suggestion
    pname = "hunspell-dict-nl-nl";
```

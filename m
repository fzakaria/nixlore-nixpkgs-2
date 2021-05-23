From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/contributing: add lib.optional
Date: Sun, 23 May 2021 16:49:38 +0000
Message-ID: <121251.rc637573168@nixpkgs.nixlore.dev>
In-Reply-To: <121251.patch.e86eb6e8e6ef@nixpkgs.nixlore.dev>
References: <121251@nixpkgs.nixlore.dev> <121251.patch.e86eb6e8e6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121251#discussion_r637573168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -181,6 +181,21 @@
> [...]
> +
> +  instead of
> +
> +  ```nix
> +  buildInputs = if stdenv.isDarwin then [ iconv ] else null;
> +  ```
> +
> +  An exception can be made when fixing a important bug without triggering a mass rebuild.

```suggestion
  As an exception, an explicit conditional expression with null can be used when fixing a important bug without triggering a mass rebuild.
```

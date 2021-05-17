From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/contributing: add lib.optional
Date: Mon, 17 May 2021 00:47:11 +0000
Message-ID: <121251.rc633165082@nixpkgs.nixlore.dev>
In-Reply-To: <121251.patch.e86eb6e8e6ef@nixpkgs.nixlore.dev>
References: <121251@nixpkgs.nixlore.dev> <121251.patch.e86eb6e8e6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121251#discussion_r633165082
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -181,6 +181,21 @@
> [...]
> +  ```nix
> +  buildInputs = lib.optional stdenv.isDarwin iconv;
> +  ```
> +
> +  instead of
> +
> +  ```nix
> +  buildInputs = if stdenv.isDarw then [ iconv ] else null;

```suggestion
  buildInputs = if stdenv.isDarwin then [ iconv ] else null;
```

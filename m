From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: improve documentation for specialised fetchers
Date: Sun, 21 Mar 2021 03:46:16 +0000
Message-ID: <112425.rc598215558@nixpkgs.nixlore.dev>
In-Reply-To: <112425.patch.400b4084343e@nixpkgs.nixlore.dev>
References: <112425@nixpkgs.nixlore.dev> <112425.patch.400b4084343e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112425#discussion_r598215558
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -47,24 +47,139 @@ A number of fetcher functions wrap part of `fetchurl` and `fetchzip`. They are m
> [...]
> +
> +`repo`
> +
> +: Name of the repository.
> +
> +`rev`
> +
> +: Git commit hash or tag (e.g. v1.0) to fetch.

```suggestion
: Git commit hash or tag (e.g. `v1.0`) to fetch.
```

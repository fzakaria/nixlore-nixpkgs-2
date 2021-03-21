From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: improve documentation for specialised fetchers
Date: Sun, 21 Mar 2021 03:47:20 +0000
Message-ID: <112425.rc598215672@nixpkgs.nixlore.dev>
In-Reply-To: <112425.patch.400b4084343e@nixpkgs.nixlore.dev>
References: <112425@nixpkgs.nixlore.dev> <112425.patch.400b4084343e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112425#discussion_r598215672
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -47,24 +47,139 @@ A number of fetcher functions wrap part of `fetchurl` and `fetchzip`. They are m
> [...]
> +This is used with [Gitiles](https://gerrit.googlesource.com/gitiles/)
> +repositories. The arguments expected are similar to `fetchgit`.
>  
>  ## `fetchFromBitbucket`
>  
> -This is used with BitBucket repositories. The arguments expected are very similar to fetchFromGitHub above.
> +Fetch a Git repository from [BitBucket](https://bitbucket.org/).
> +Bitbucket repository URLs are in the format

```suggestion
BitBucket repository URLs are in the format
```

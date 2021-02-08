From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: improve documentation for specialised fetchers
Date: Mon, 08 Feb 2021 19:26:45 +0000
Message-ID: <112425.rc572309843@nixpkgs.nixlore.dev>
In-Reply-To: <112425.patch.400b4084343e@nixpkgs.nixlore.dev>
References: <112425@nixpkgs.nixlore.dev> <112425.patch.400b4084343e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112425#discussion_r572309843
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -47,24 +47,131 @@ A number of fetcher functions wrap part of `fetchurl` and `fetchzip`. They are m
> [...]
> -`fetchFromGitHub` expects four arguments. `owner` is a string corresponding to the GitHub user or organization that controls this repository. `repo` corresponds to the name of the software repository. These are located at the top of every GitHub HTML page as `owner`/`repo`. `rev` corresponds to the Git commit hash or tag (e.g `v1.0`) that will be downloaded from Git. Finally, `sha256` corresponds to the hash of the extracted directory. Again, other hash algorithms are also available but `sha256` is currently preferred.
> +Fetch a Git repository from [GitHub](https://github.com/).
> +
> +### Required arguments
> +
> +`owner`
> +
> +: GitHub user or organization that controls this repository.

The colon as a bullet point looks a little weird to me (in the rendered markdown). Maybe use the typical `*`, or nothing at all?

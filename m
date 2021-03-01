From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Mon, 01 Mar 2021 11:24:27 +0000
Message-ID: <102225.rc584635117@nixpkgs.nixlore.dev>
In-Reply-To: <102225.patch.83a0627f337a@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev> <102225.patch.83a0627f337a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#discussion_r584635117
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -68,3 +68,7 @@ This is used with Savannah repositories. The arguments expected are very similar
>  ## `fetchFromRepoOrCz`
>  
>  This is used with repo.or.cz repositories. The arguments expected are very similar to fetchFromGitHub above.
> +
> +## `fetchFromSourcehut`
> +
> +This is used with sourcehut repositories. The arguments expected are very similar to fetchFromGitHub above.

Probably should explain the quirk that the `owner` field needs to include the prefix.

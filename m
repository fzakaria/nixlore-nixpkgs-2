From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve `fetchFromGitLab` manual
Date: Mon, 05 Jun 2023 19:34:54 +0000
Message-ID: <236111.rc1218507049@nixpkgs.nixlore.dev>
In-Reply-To: <236111.patch.e5ea6e7a666d@nixpkgs.nixlore.dev>
References: <236111@nixpkgs.nixlore.dev> <236111.patch.e5ea6e7a666d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236111#discussion_r1218507049
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -132,19 +132,25 @@ A number of fetcher functions wrap part of `fetchurl` and `fetchzip`. They are m
> [...]
>  ## `fetchFromGitLab` {#fetchfromgitlab}
>  
> -This is used with GitLab repositories. The arguments expected are very similar to `fetchFromGitHub` above.
> +This is used with GitLab repositories. Expects `owner`, `repo`, `rev`, and `hash`.
> +
> +To use a specific GitLab instance, use `domain` (defaults to `"gitlab.com"`).
> +
> +`fetchFromGitLab` behaves similarly to `fetchFromGitHub`, see above.

```suggestion
```

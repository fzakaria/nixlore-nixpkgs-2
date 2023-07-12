From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] submitting-changes.chapter.md: explain *why* we have three branches
Date: Wed, 12 Jul 2023 19:23:55 +0000
Message-ID: <225920.rc1261635608@nixpkgs.nixlore.dev>
In-Reply-To: <225920.rc1166502219@nixpkgs.nixlore.dev>
References: <225920@nixpkgs.nixlore.dev> <225920.rc1166502219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225920#discussion_r1261635608
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -214,47 +214,87 @@ The last checkbox is fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blo
> [...]
> +The nixpkgs repo has three major branches: `master`, `staging`, and
> +`staging-next`.
> +
> +The most important distinction between them is that `staging`
> +(colored red in the diagram below) can receive commits which cause
> +a mass-rebuild (for example, anything that changes the `drvPath` of
> +`stdenv`).  The other two branches `staging-next` and `master`
> +(colored green in the diagram below) can *not* receive commits which

Yes, I'm aware that colorblind people exist, which is one of the reasons why this PR switches from *pastels* to primary colors.

Mentioning the fact that certain parts of the diagram are certain colors does not hurt, even if a few people cannot see those colors.

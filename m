From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] submitting-changes.chapter.md: explain *why* we have three branches
Date: Fri, 14 Apr 2023 08:43:19 +0000
Message-ID: <225920.rc1166505198@nixpkgs.nixlore.dev>
In-Reply-To: <225920.patch.b3fa79bb8965@nixpkgs.nixlore.dev>
References: <225920@nixpkgs.nixlore.dev> <225920.patch.b3fa79bb8965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225920#discussion_r1166505198
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -214,47 +214,87 @@ The last checkbox is fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blo
> [...]
> +manual merge to make sure it is good use of compute power.
> +
> +Nixpkgs has two branches so that there is one branch (`staging`)
> +which accepts mass-rebuilding commits, and one fast-rebuilding
> +branch which accepts independent PRs (`master`).  The `staging-next`
> +branch allows the Hydra operators to "batch up" groups of commits to
> +`staging` to be built.  By keeping the `staging-next` branch
> +separate from `staging`, this "batching" decision does not block

```suggestion
separate from `staging`, this batching does not block
```

Nothing peculiar about batching that seems to warrant putting it in quotes.

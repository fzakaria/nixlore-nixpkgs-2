From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Add section for mass-ping handling
Date: Sun, 11 Jun 2023 14:03:26 +0000
Message-ID: <237182.rc1225822498@nixpkgs.nixlore.dev>
In-Reply-To: <237182.patch.6b1052e4e327@nixpkgs.nixlore.dev>
References: <237182@nixpkgs.nixlore.dev> <237182.patch.6b1052e4e327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237182#discussion_r1225822498
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -66,9 +66,11 @@ Useful git commands that can help a lot with this are `git commit --patch --amen
> [...]
>  rebasing, care must be taken to include only the intended changes, otherwise
> -many CODEOWNERS will be inadvertently requested for review.  To achieve this,
> +many CODEOWNERS will be inadvertently requested for review. To achieve this,
>  rebasing should not be performed directly on the target branch, but on the merge
> -base between the current and target branch.
> +base between the current and target branch. As an additional precautionary measure,
> +you should temporarily mark the PR as draft for the duration of the operation.
> +Draft PRs won't ping any people.

They won't ping anyone through codeowners, but ofborg will still request people (iirc).

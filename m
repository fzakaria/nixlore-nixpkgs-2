From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] submitting-changes.chapter.md: Suggest adding cosmetic changes to .git-blame-ignore-revs
Date: Fri, 19 Aug 2022 20:38:06 +0000
Message-ID: <187498.rc950543409@nixpkgs.nixlore.dev>
In-Reply-To: <187498.patch.45a37a17ba9c@nixpkgs.nixlore.dev>
References: <187498@nixpkgs.nixlore.dev> <187498.patch.45a37a17ba9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187498#discussion_r950543409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -21,6 +21,10 @@
>  
>  - Make commits of logical units.
>  
> +- Using a separate commit, register into the `.git-blame-ignore-revs` file any commits that you believe may be distracting when using `git blame`. The most common examples include commits that introduce purely cosmetic changes, such as commits that only rename symbols or adjust indentation.

I think we should add to only do this for bigger changes to not collect very small commits.

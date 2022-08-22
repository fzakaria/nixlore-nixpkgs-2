From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] submitting-changes.chapter.md: Suggest adding cosmetic changes to .git-blame-ignore-revs
Date: Mon, 22 Aug 2022 20:47:20 +0000
Message-ID: <187498.rc951897438@nixpkgs.nixlore.dev>
In-Reply-To: <187498.patch.45a37a17ba9c@nixpkgs.nixlore.dev>
References: <187498@nixpkgs.nixlore.dev> <187498.patch.45a37a17ba9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187498#discussion_r951897438
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -21,6 +21,10 @@
>  
>  - Make commits of logical units.
>  
> +- Using a separate commit, register into the `.git-blame-ignore-revs` file any commits that you believe may be distracting when using `git blame`. The most common examples include commits that introduce purely cosmetic changes, such as commits that only rename symbols or adjust indentation.
> +
> +  - It is important that a PR containing both a cosmetic commit and a commit adding the hash to the `.git-blame-ignore-revs` file be taken into the upstream `nixpkgs` repository specifically via a merge commit; if any such PR is taken in via a rebase, for example, the hash of the cosmetic commit will change to something other than what is registered in the `.git-blame-ignore-revs` file.

```suggestion
  - It is important that a pull request containing both a cosmetic commit and a commit adding the hash to the `.git-blame-ignore-revs` file be taken into the upstream `nixpkgs` repository specifically via a merge commit; if any such pull request is taken in via a rebase, the hash of the cosmetic commit will change to something other than what is registered in the `.git-blame-ignore-revs` file.
```

Please do not use abbreviations without introducing them.

I removed "for example", because it's not clear what that refers to: rebase or commit hash.

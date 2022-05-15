From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkcut: avoid dirty PYTHONPATH
Date: Sun, 15 May 2022 13:47:02 +0000
Message-ID: <173143.rc873172397@nixpkgs.nixlore.dev>
In-Reply-To: <173143.rc873171934@nixpkgs.nixlore.dev>
References: <173143@nixpkgs.nixlore.dev> <173143.rc873171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173143#discussion_r873172397
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -236,7 +236,7 @@ The `master` branch is the main development branch. It should only see non-break
>  
>  ### Staging branch {#submitting-changes-staging-branch}
>  
> -The `staging` branch is a development branch where mass-rebuilds go. It should only see non-breaking mass-rebuild commits. That means it is not to be used for testing, and changes must have been well tested already. If the branch is already in a broken state, please refrain from adding extra new breakages.
> +The `staging` branch is a development branch where mass-rebuilds go. Mass rebuilds are commits that cause rebuilds for many packages, like more than 500 (or perhaps, if it's 'light' packages, 1000). It should only see non-breaking mass-rebuild commits. That means it is not to be used for testing, and changes must have been well tested already. If the branch is already in a broken state, please refrain from adding extra new breakages.

oops, already PR'ed that separately at #172164, accidentally left the commit in this one. removed.

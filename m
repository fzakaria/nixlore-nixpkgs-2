From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: allow usage of advanced search feature
Date: Wed, 05 Jul 2023 09:53:31 +0000
Message-ID: <220325.rc1252857458@nixpkgs.nixlore.dev>
In-Reply-To: <220325.patch.e977a4f8a0e2@nixpkgs.nixlore.dev>
References: <220325@nixpkgs.nixlore.dev> <220325.patch.e977a4f8a0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220325#discussion_r1252857458
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/update.py b/pkgs/applications/version-management/gitlab/update.py
> @@ -342,6 +351,7 @@ def commit_gitlab(old_version: str, new_version: str, new_rev: str) -> None:
>              "gitlab-pages",
>              "gitlab-shell",
>              "gitlab-workhorse",
> +            "gitlab-elasticsearch-worker",

```suggestion
            "gitlab-elasticsearch-indexer",
```

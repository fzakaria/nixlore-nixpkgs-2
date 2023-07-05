From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: allow usage of advanced search feature
Date: Wed, 05 Jul 2023 09:56:43 +0000
Message-ID: <220325.rc1252861187@nixpkgs.nixlore.dev>
In-Reply-To: <220325.patch.e977a4f8a0e2@nixpkgs.nixlore.dev>
References: <220325@nixpkgs.nixlore.dev> <220325.patch.e977a4f8a0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220325#discussion_r1252861187
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8130,6 +8130,8 @@ with pkgs;
>  
>    gitlab-workhorse = callPackage ../applications/version-management/gitlab/gitlab-workhorse { };
>  
> +  gitlab-elasticsearch-worker = callPackage ../applications/version-management/gitlab/gitlab-elasticsearch-worker { };

The upstream repository is called `gitlab-elasticsearch-indexer`

```suggestion
  gitlab-elasticsearch-indexer = callPackage ../applications/version-management/gitlab/gitlab-elasticsearch-indexer { };
```

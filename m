From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yamlfix: init at 0.7.2
Date: Mon, 22 Nov 2021 13:36:33 +0000
Message-ID: <146994.rc754285620@nixpkgs.nixlore.dev>
In-Reply-To: <146994.patch.c94f1a0593a4@nixpkgs.nixlore.dev>
References: <146994@nixpkgs.nixlore.dev> <146994.patch.c94f1a0593a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146994#discussion_r754285620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6250,6 +6250,12 @@
>      githubId = 15692230;
>      name = "Muhammad Herdiansyah";
>    };
> +  koozz = {

Please cherry-pick the commit into the PR where you are adding yourself as a maintainer to a package. This makes sure all maintainers entries are actually used and we do not collect stale ones.

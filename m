From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: Remove doBuild = false, remove some stale substituteInPlace, fix some hanging tests on darwin
Date: Tue, 02 Feb 2021 13:44:00 +0000
Message-ID: <111646.c771643802@nixpkgs.nixlore.dev>
In-Reply-To: <111646@nixpkgs.nixlore.dev>
References: <111646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111646#issuecomment-771643802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111646` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and are new build failures:

- apache-airflow: log https://termbin.com/ucez <https://termbin.com/ucez>
- (python37Packages.apache-airflow): log was empty

8 packages built:

- archivy
- doit
- fdroidserver
- git-repo-updater
- legit
- octant
- python37Packages.deform
- python37Packages.doit

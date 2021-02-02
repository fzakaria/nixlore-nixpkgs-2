From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: Remove doBuild = false, remove some stale substituteInPlace, fix some hanging tests on darwin
Date: Tue, 02 Feb 2021 14:15:38 +0000
Message-ID: <111646.c771663960@nixpkgs.nixlore.dev>
In-Reply-To: <111646@nixpkgs.nixlore.dev>
References: <111646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111646#issuecomment-771663960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111646` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build and are new build failures:

- apache-airflow: log https://termbin.com/pfze <https://termbin.com/pfze>
- (python37Packages.apache-airflow): log was empty
- python37Packages.Nikola: log https://termbin.com/ufnn <https://termbin.com/ufnn>
- python38Packages.Nikola: log was empty
- python39Packages.Nikola: log was empty

33 packages built:

- archivy
- doit (python38Packages.doit)
- fdroidserver
- git-repo-updater
- legit
- octant
- python37Packages.deform
- python37Packages.doit
- python37Packages.dufte
- python37Packages.exdown
- python37Packages.git-sweep
- python37Packages.jupyterlab-git
- python37Packages.nbdime
- python37Packages.perfplot
- python37Packages.somajo
- python38Packages.deform
- python38Packages.dufte
- python38Packages.exdown
- python38Packages.git-sweep
- python38Packages.jupyterlab-git
- python38Packages.nbdime
- python38Packages.perfplot
- python38Packages.somajo
- python39Packages.deform
- python39Packages.doit
- python39Packages.dufte
- python39Packages.exdown
- python39Packages.git-sweep
- python39Packages.jupyterlab-git
- python39Packages.nbdime
- python39Packages.perfplot
- python39Packages.somajo
- vcs

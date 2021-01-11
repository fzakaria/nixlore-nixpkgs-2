From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: mark as broken or fix
Date: Mon, 11 Jan 2021 21:38:12 +0000
Message-ID: <108977.c758241482@nixpkgs.nixlore.dev>
In-Reply-To: <108977@nixpkgs.nixlore.dev>
References: <108977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108977#issuecomment-758241482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108977` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- python37Packages.optuna
- python38Packages.optuna
- python39Packages.cliff

  1 package failed to build and are new build failure:

- python37Packages.cliff: log was empty

1 package built:

- python38Packages.cliff

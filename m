From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.mysqlclient: 2.0.2 -> 2.0.3
Date: Sat, 02 Jan 2021 09:21:21 +0000
Message-ID: <108195.c753451339@nixpkgs.nixlore.dev>
In-Reply-To: <108195@nixpkgs.nixlore.dev>
References: <108195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108195#issuecomment-753451339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or torch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108195` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- mlflow-server

  3 packages failed to build and are new build failures:

- python37Packages.patator
- python38Packages.patator
- python39Packages.patator

3 packages built:

- python37Packages.mysqlclient
- python38Packages.mysqlclient
- python39Packages.mysqlclient

ERROR: Could not find a version that satisfies the requirement psycopg2-binary (from patator)
ERROR: No matching distribution found for psycopg2-binary

created a Pr fix patator.

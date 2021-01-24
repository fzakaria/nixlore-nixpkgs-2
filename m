From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wasmer: make cargoHash invariant to the Python version
Date: Sun, 24 Jan 2021 00:03:47 +0000
Message-ID: <110580.c766236771@nixpkgs.nixlore.dev>
In-Reply-To: <110580@nixpkgs.nixlore.dev>
References: <110580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110580#issuecomment-766236771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110580` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- python39Packages.starlette

  2 packages failed to build and are new build failures:

- python38Packages.fastapi: log was empty
- python38Packages.starlette: log https://termbin.com/suqg <https://termbin.com/suqg>

14 packages built:

- python37Packages.fastapi
- python37Packages.fastdiff
- python37Packages.graphene
- python37Packages.snapshottest
- python37Packages.starlette
- python37Packages.wasmer
- python38Packages.fastdiff
- python38Packages.graphene
- python38Packages.snapshottest
- python38Packages.wasmer
- python39Packages.fastdiff
- python39Packages.graphene
- python39Packages.snapshottest
- python39Packages.wasmer

Not sure why this fails but since we are building a new package I am going to ignore it for now.

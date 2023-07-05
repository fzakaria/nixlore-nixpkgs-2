From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make pre-commit use venv's even for `meta` hooks
Date: Wed, 05 Jul 2023 14:10:18 +0000
Message-ID: <241698.rc1253170385@nixpkgs.nixlore.dev>
In-Reply-To: <241698@nixpkgs.nixlore.dev>
References: <241698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241698#discussion_r1253170385
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pre-commit/meta-hook-rewiring.patch b/pkgs/tools/misc/pre-commit/meta-hook-rewiring.patch
> @@ -0,0 +1,182 @@
> [...]
> + pre_commit/commands/gc.py         |  3 ++-
> + setup.cfg                         |  2 ++
> + 5 files changed, 66 insertions(+), 3 deletions(-)
> +
> +diff --git a/.pre-commit-hooks.yaml b/.pre-commit-hooks.yaml
> +index e1aaf58..aee247a 100644
> +--- a/.pre-commit-hooks.yaml
> ++++ b/.pre-commit-hooks.yaml

When it encounters a repo that allegedly includes pre-commit hooks, pre-commit looks for this file to get metadata about them.  Here I have patched in the meta hooks.

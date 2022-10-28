From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: remove setuptools_rust from runtime dependencies
Date: Fri, 28 Oct 2022 06:19:39 +0000
Message-ID: <198189.c1294514237@nixpkgs.nixlore.dev>
In-Reply-To: <198189@nixpkgs.nixlore.dev>
References: <198189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198189#issuecomment-1294514237
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-198189-to-release-22.05 origin/release-22.05
cd .worktree/backport-198189-to-release-22.05
git checkout -b backport-198189-to-release-22.05
ancref=$(git merge-base 4c81ed6ef95450f8b49cb7c26971b5dba4275a2a a7a59fe459e4f1dfccfd300ed503a7d6baaf5d01)
git cherry-pick -x $ancref..a7a59fe459e4f1dfccfd300ed503a7d6baaf5d01
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage: add npmWorkspace and npmPruneFlags args
Date: Sat, 08 Jul 2023 11:46:27 +0000
Message-ID: <233804.c1627167162@nixpkgs.nixlore.dev>
In-Reply-To: <233804@nixpkgs.nixlore.dev>
References: <233804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233804#issuecomment-1627167162
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-233804-to-release-23.05 origin/release-23.05
cd .worktree/backport-233804-to-release-23.05
git checkout -b backport-233804-to-release-23.05
ancref=$(git merge-base 58f16ff9d24757aeb9b75f9b0aa0a39708ab140d 3990bb5b5ee89fa64a6a6b5a3e486bdabe7290b9)
git cherry-pick -x $ancref..3990bb5b5ee89fa64a6a6b5a3e486bdabe7290b9
```

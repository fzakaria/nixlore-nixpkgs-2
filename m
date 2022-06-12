From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 102.0.5005.61 -> 102.0.5005.115
Date: Sun, 12 Jun 2022 10:24:31 +0000
Message-ID: <177330.c1153123035@nixpkgs.nixlore.dev>
In-Reply-To: <177330@nixpkgs.nixlore.dev>
References: <177330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177330#issuecomment-1153123035
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-177330-to-release-22.05 origin/release-22.05
cd .worktree/backport-177330-to-release-22.05
git checkout -b backport-177330-to-release-22.05
ancref=$(git merge-base ffaf07b91571d24c9acdd923da6db2e5079c1cb6 69c4953f4b6bf2ed6df453a20be9537d52ceee29)
git cherry-pick -x $ancref..69c4953f4b6bf2ed6df453a20be9537d52ceee29
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.60.1 -> 1.60.2
Date: Fri, 24 Sep 2021 20:57:35 +0000
Message-ID: <139041.c926914910@nixpkgs.nixlore.dev>
In-Reply-To: <139041@nixpkgs.nixlore.dev>
References: <139041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139041#issuecomment-926914910
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-139041-to-release-21.05 origin/release-21.05
cd .worktree/backport-139041-to-release-21.05
git checkout -b backport-139041-to-release-21.05
ancref=$(git merge-base ed4f741c9c7ff7d2283d216debd3a721fd1b6ec2 a946fb970f985e20d038e9d12c0db68a8b3b2f19)
git cherry-pick -x $ancref..a946fb970f985e20d038e9d12c0db68a8b3b2f19
```

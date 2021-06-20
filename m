From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.certifi: does not support python2
Date: Sun, 20 Jun 2021 13:44:12 +0000
Message-ID: <127561.c864557555@nixpkgs.nixlore.dev>
In-Reply-To: <127561@nixpkgs.nixlore.dev>
References: <127561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127561#issuecomment-864557555
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-127561-to-release-21.05 origin/release-21.05
cd .worktree/backport-127561-to-release-21.05
git checkout -b backport-127561-to-release-21.05
ancref=$(git merge-base 34e5bf44fb04c6bb524e1af77c190cd810afb1cf 7748af9fff7867dc7c413c762b36793537b6cf47)
git cherry-pick -x $ancref..7748af9fff7867dc7c413c762b36793537b6cf47
```

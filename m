From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.8.1 -> 3.8.2
Date: Sun, 03 Sep 2023 12:44:34 +0000
Message-ID: <253038.c1704296695@nixpkgs.nixlore.dev>
In-Reply-To: <253038@nixpkgs.nixlore.dev>
References: <253038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253038#issuecomment-1704296695
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-253038-to-release-23.05 origin/release-23.05
cd .worktree/backport-253038-to-release-23.05
git checkout -b backport-253038-to-release-23.05
ancref=$(git merge-base d405639f3a525bd8e53d2ae4fb7b05f369946aad 60c7f62cedd9f91c8ed6538479d515e9d95983b7)
git cherry-pick -x $ancref..60c7f62cedd9f91c8ed6538479d515e9d95983b7
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: 113.0.2-1 -> 114.0.1-2
Date: Tue, 13 Jun 2023 04:58:19 +0000
Message-ID: <237072.c1588546453@nixpkgs.nixlore.dev>
In-Reply-To: <237072@nixpkgs.nixlore.dev>
References: <237072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237072#issuecomment-1588546453
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-237072-to-release-23.05 origin/release-23.05
cd .worktree/backport-237072-to-release-23.05
git checkout -b backport-237072-to-release-23.05
ancref=$(git merge-base 6262a46ba8e0dc1635ac301b165d7b3e34aae274 a8fc5424ad2299c59ca8b1de1f662872c343acc0)
git cherry-pick -x $ancref..a8fc5424ad2299c59ca8b1de1f662872c343acc0
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfsprogs: 2022.5.17 -> 2022.10.3
Date: Tue, 10 Jan 2023 20:35:34 +0000
Message-ID: <198861.c1377815494@nixpkgs.nixlore.dev>
In-Reply-To: <198861@nixpkgs.nixlore.dev>
References: <198861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198861#issuecomment-1377815494
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-198861-to-release-22.11 origin/release-22.11
cd .worktree/backport-198861-to-release-22.11
git checkout -b backport-198861-to-release-22.11
ancref=$(git merge-base f7ecc5425cf4047066a4e9315ee15979156ad845 f5b4adae0ba43bde6e0688c50a0ad076b21a3a2c)
git cherry-pick -x $ancref..f5b4adae0ba43bde6e0688c50a0ad076b21a3a2c
```

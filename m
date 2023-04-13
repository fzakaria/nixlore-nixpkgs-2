From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] canonicaljson: 1.6.5 -> 2.0.0, matrix-synapse: 1.80.0 -> 1.81.0
Date: Thu, 13 Apr 2023 10:20:53 +0000
Message-ID: <225763.c1506718610@nixpkgs.nixlore.dev>
In-Reply-To: <225763@nixpkgs.nixlore.dev>
References: <225763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225763#issuecomment-1506718610
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-225763-to-release-22.11 origin/release-22.11
cd .worktree/backport-225763-to-release-22.11
git checkout -b backport-225763-to-release-22.11
ancref=$(git merge-base 2dfbb7c8891da0429caa8c0d198570bd58d0f9be 1291a568f27da22c635c6316752bc747c594fe67)
git cherry-pick -x $ancref..1291a568f27da22c635c6316752bc747c594fe67
```

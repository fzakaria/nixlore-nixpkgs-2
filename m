From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird*: 102.7.2 -> 102.8.0
Date: Sun, 19 Feb 2023 08:36:25 +0000
Message-ID: <216981.c1435926098@nixpkgs.nixlore.dev>
In-Reply-To: <216981@nixpkgs.nixlore.dev>
References: <216981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216981#issuecomment-1435926098
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-216981-to-release-22.11 origin/release-22.11
cd .worktree/backport-216981-to-release-22.11
git checkout -b backport-216981-to-release-22.11
ancref=$(git merge-base f71f6c1c9462eff971d2380f5c6bc8ddbcc031d9 2a251d874a1704c051e66d5ba7204d74ae0f4f41)
git cherry-pick -x $ancref..2a251d874a1704c051e66d5ba7204d74ae0f4f41
```

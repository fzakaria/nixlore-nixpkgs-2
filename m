From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 5.12.13 -> 5.13.0
Date: Mon, 05 Jul 2021 11:18:47 +0000
Message-ID: <128842.c874033138@nixpkgs.nixlore.dev>
In-Reply-To: <128842@nixpkgs.nixlore.dev>
References: <128842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128842#issuecomment-874033138
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-128842-to-release-21.05 origin/release-21.05
cd .worktree/backport-128842-to-release-21.05
git checkout -b backport-128842-to-release-21.05
ancref=$(git merge-base 0c1c0634d21386d2f8fe46ca37383cea34b1fab1 741f6efc6bac0c79f5f280bf0e1e8fa82c9020af)
git cherry-pick -x $ancref..741f6efc6bac0c79f5f280bf0e1e8fa82c9020af
```

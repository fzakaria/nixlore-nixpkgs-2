From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kernel updates for 2023-02-14
Date: Wed, 15 Feb 2023 13:48:47 +0000
Message-ID: <216359.c1431398830@nixpkgs.nixlore.dev>
In-Reply-To: <216359@nixpkgs.nixlore.dev>
References: <216359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216359#issuecomment-1431398830
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-216359-to-release-22.11 origin/release-22.11
cd .worktree/backport-216359-to-release-22.11
git checkout -b backport-216359-to-release-22.11
ancref=$(git merge-base fffcd79090d9b01782bb939c19272e80df6c5c62 d55b0cc345e7fbae553ed97ac7a438a5b80d85ab)
git cherry-pick -x $ancref..d55b0cc345e7fbae553ed97ac7a438a5b80d85ab
```

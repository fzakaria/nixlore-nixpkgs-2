From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_5_19: drop
Date: Fri, 04 Nov 2022 12:55:40 +0000
Message-ID: <198992.c1303488657@nixpkgs.nixlore.dev>
In-Reply-To: <198992@nixpkgs.nixlore.dev>
References: <198992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198992#issuecomment-1303488657
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-198992-to-release-22.05 origin/release-22.05
cd .worktree/backport-198992-to-release-22.05
git checkout -b backport-198992-to-release-22.05
ancref=$(git merge-base c3033dafb0ee623203adcb72cdfa64fb8341d484 d666b6c19a486862ad3676fea5f9816e52b9dbe8)
git cherry-pick -x $ancref..d666b6c19a486862ad3676fea5f9816e52b9dbe8
```

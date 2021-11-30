From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Tue, 30 Nov 2021 13:56:07 +0000
Message-ID: <125948.c982659056@nixpkgs.nixlore.dev>
In-Reply-To: <125948@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#issuecomment-982659056
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-125948-to-release-21.05 origin/release-21.05
cd .worktree/backport-125948-to-release-21.05
git checkout -b backport-125948-to-release-21.05
ancref=$(git merge-base 716815ce2a1fcb135843c7441648a59d62fb6eb6 abbe8cbc4843c213947abef70eb11f10ebea96f1)
git cherry-pick -x $ancref..abbe8cbc4843c213947abef70eb11f10ebea96f1
```

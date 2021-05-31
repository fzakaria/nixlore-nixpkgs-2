From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lowdown: fix aarch64-darwin by removing deprecated sandbox
Date: Mon, 31 May 2021 07:24:15 +0000
Message-ID: <125004.c851263049@nixpkgs.nixlore.dev>
In-Reply-To: <125004@nixpkgs.nixlore.dev>
References: <125004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125004#issuecomment-851263049
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-125004-to-release-21.05 origin/release-21.05
cd .worktree/backport-125004-to-release-21.05
git checkout -b backport-125004-to-release-21.05
ancref=$(git merge-base 6094bec3c3cb811800f6f71a8951328487b6df8c ded7f8f89567b63096a41d90177fb7a4e702c7a5)
git cherry-pick -x $ancref..ded7f8f89567b63096a41d90177fb7a4e702c7a5
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] CODEOWNERS: remove superherointj
Date: Thu, 30 Mar 2023 23:28:12 +0000
Message-ID: <223914.c1491092399@nixpkgs.nixlore.dev>
In-Reply-To: <223914@nixpkgs.nixlore.dev>
References: <223914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223914#issuecomment-1491092399
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-223914-to-release-22.11 origin/release-22.11
cd .worktree/backport-223914-to-release-22.11
git checkout -b backport-223914-to-release-22.11
ancref=$(git merge-base 3947e917cff9fae375de969bd31d12e4be7ca44b a51fb98f7347cfc1cca6902a24afbcfee75dad3e)
git cherry-pick -x $ancref..a51fb98f7347cfc1cca6902a24afbcfee75dad3e
```

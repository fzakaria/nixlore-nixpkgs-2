From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-tools: fix Hydra breakage on Darwin
Date: Sat, 18 Jun 2022 07:32:08 +0000
Message-ID: <176480.c1159385480@nixpkgs.nixlore.dev>
In-Reply-To: <176480@nixpkgs.nixlore.dev>
References: <176480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176480#issuecomment-1159385480
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-176480-to-release-22.05 origin/release-22.05
cd .worktree/backport-176480-to-release-22.05
git checkout -b backport-176480-to-release-22.05
ancref=$(git merge-base e2de23b6db6c1f36bbf52e953929bb9283c549bf b7526918cbf9a4819010c877f56355593be8cb8e)
git cherry-pick -x $ancref..b7526918cbf9a4819010c877f56355593be8cb8e
```

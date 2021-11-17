From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: Add kernel config required for QCA6390 bluetooth (XPS 9310)
Date: Wed, 17 Nov 2021 17:34:44 +0000
Message-ID: <144409.c971803514@nixpkgs.nixlore.dev>
In-Reply-To: <144409@nixpkgs.nixlore.dev>
References: <144409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144409#issuecomment-971803514
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-144409-to-release-21.05 origin/release-21.05
cd .worktree/backport-144409-to-release-21.05
git checkout -b backport-144409-to-release-21.05
ancref=$(git merge-base 2a909594f14ee6ed3297bff75015300e30216da2 13dc25bd674afbfeefb47a7d523179983f780868)
git cherry-pick -x $ancref..13dc25bd674afbfeefb47a7d523179983f780868
```

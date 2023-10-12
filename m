From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glslls: 0.4.1 -> 0.5.0
Date: Thu, 12 Oct 2023 23:01:25 +0000
Message-ID: <259953.c1760484641@nixpkgs.nixlore.dev>
In-Reply-To: <259953@nixpkgs.nixlore.dev>
References: <259953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259953#issuecomment-1760484641
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-259953-to-release-23.05 origin/release-23.05
cd .worktree/backport-259953-to-release-23.05
git checkout -b backport-259953-to-release-23.05
ancref=$(git merge-base 2aa92f3e7a9e49cc2b3911e9f761995076a81253 49af60fb77d581032ee26922697ced196e30d564)
git cherry-pick -x $ancref..49af60fb77d581032ee26922697ced196e30d564
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: convert 21.05 release notes to CommonMark
Date: Wed, 23 Jun 2021 17:52:35 +0000
Message-ID: <127734.c867040949@nixpkgs.nixlore.dev>
In-Reply-To: <127734@nixpkgs.nixlore.dev>
References: <127734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127734#issuecomment-867040949
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-127734-to-release-21.05 origin/release-21.05
cd .worktree/backport-127734-to-release-21.05
git checkout -b backport-127734-to-release-21.05
ancref=$(git merge-base 1cc751cca16a5f5c0100cf74d46eef30a8f317eb 32c2dd304d5e1b2a48a0772f906d0cc86332992e)
git cherry-pick -x $ancref..32c2dd304d5e1b2a48a0772f906d0cc86332992e
```

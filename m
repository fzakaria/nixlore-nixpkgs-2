From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox, firefox-bin: 90.0.1 -> 90.0.2
Date: Fri, 23 Jul 2021 16:01:46 +0000
Message-ID: <131181.c885739508@nixpkgs.nixlore.dev>
In-Reply-To: <131181@nixpkgs.nixlore.dev>
References: <131181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131181#issuecomment-885739508
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-131181-to-release-21.05 origin/release-21.05
cd .worktree/backport-131181-to-release-21.05
git checkout -b backport-131181-to-release-21.05
ancref=$(git merge-base 63b306d84841154a2e1cd195e3e2b2cf4efa86cd 82feb1120172e0615e1f6f4dc517a69e8c6c03f6)
git cherry-pick -x $ancref..82feb1120172e0615e1f6f4dc517a69e8c6c03f6
```

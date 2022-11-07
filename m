From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-canary: 0.0.142 -> 0.0.143
Date: Mon, 07 Nov 2022 13:38:03 +0000
Message-ID: <200002.c1305630412@nixpkgs.nixlore.dev>
In-Reply-To: <200002@nixpkgs.nixlore.dev>
References: <200002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200002#issuecomment-1305630412
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-200002-to-release-22.05 origin/release-22.05
cd .worktree/backport-200002-to-release-22.05
git checkout -b backport-200002-to-release-22.05
ancref=$(git merge-base 011e62ddd7575836aa85245c9c38585e6b2f5078 9185b136d3e211a1f2237a8074698eb8e08a5af5)
git cherry-pick -x $ancref..9185b136d3e211a1f2237a8074698eb8e08a5af5
```

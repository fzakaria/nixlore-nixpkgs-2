From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php82: 8.2.8 -> 8.2.9
Date: Wed, 16 Aug 2023 20:24:05 +0000
Message-ID: <248383.c1681223191@nixpkgs.nixlore.dev>
In-Reply-To: <248383@nixpkgs.nixlore.dev>
References: <248383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248383#issuecomment-1681223191
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-248383-to-release-23.05 origin/release-23.05
cd .worktree/backport-248383-to-release-23.05
git checkout -b backport-248383-to-release-23.05
ancref=$(git merge-base 4d2389b927696ef8da4ef76b03f2d306faf87929 1f093dfa6fd4a453401ba8752c0021c2d1eb40f4)
git cherry-pick -x $ancref..1f093dfa6fd4a453401ba8752c0021c2d1eb40f4
```

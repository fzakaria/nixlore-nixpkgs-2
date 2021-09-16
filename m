From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-agent: 0.18.2 -> 0.18.4
Date: Thu, 16 Sep 2021 11:20:42 +0000
Message-ID: <138119.c920813618@nixpkgs.nixlore.dev>
In-Reply-To: <138119@nixpkgs.nixlore.dev>
References: <138119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138119#issuecomment-920813618
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-138119-to-release-21.05 origin/release-21.05
cd .worktree/backport-138119-to-release-21.05
git checkout -b backport-138119-to-release-21.05
ancref=$(git merge-base a39ee95a86b1fbdfa9edd65f3810b23d82457241 fea9321b05c1ce6937296bbcbac997a9f2bd0150)
git cherry-pick -x $ancref..fea9321b05c1ce6937296bbcbac997a9f2bd0150
```

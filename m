From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-fresh: 7.1.4.2 -> 7.1.5.2
Date: Fri, 23 Jul 2021 14:52:54 +0000
Message-ID: <131184.c885695538@nixpkgs.nixlore.dev>
In-Reply-To: <131184@nixpkgs.nixlore.dev>
References: <131184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131184#issuecomment-885695538
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-131184-to-release-21.05 origin/release-21.05
cd .worktree/backport-131184-to-release-21.05
git checkout -b backport-131184-to-release-21.05
ancref=$(git merge-base 0acf96eb7f42651147261441a384c10854a5cde5 bc11ce2abd2c91c9cde267a29d73b7cbe6f9c774)
git cherry-pick -x $ancref..bc11ce2abd2c91c9cde267a29d73b7cbe6f9c774
```

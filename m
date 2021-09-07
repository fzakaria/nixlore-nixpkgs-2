From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux_{4_14,4_19,5_4,5_10,5_13}_hardened: update patches
Date: Tue, 07 Sep 2021 23:42:24 +0000
Message-ID: <136944.c914698738@nixpkgs.nixlore.dev>
In-Reply-To: <136944@nixpkgs.nixlore.dev>
References: <136944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136944#issuecomment-914698738
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-136944-to-release-21.05 origin/release-21.05
cd .worktree/backport-136944-to-release-21.05
git checkout -b backport-136944-to-release-21.05
ancref=$(git merge-base 82d19cb068d7213c8beaa96220f1d81d57a28381 abfa8098ace1c87c6591cb27f9c1ac19d6081e9b)
git cherry-pick -x $ancref..abfa8098ace1c87c6591cb27f9c1ac19d6081e9b
```

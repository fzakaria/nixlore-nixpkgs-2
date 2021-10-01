From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud: 20.0.12 -> 20.0.13, 21.0.4 -> 21.0.5, 22.1.1 -> 22.2.0
Date: Fri, 01 Oct 2021 16:44:06 +0000
Message-ID: <140089.c932385733@nixpkgs.nixlore.dev>
In-Reply-To: <140089@nixpkgs.nixlore.dev>
References: <140089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140089#issuecomment-932385733
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-140089-to-release-21.05 origin/release-21.05
cd .worktree/backport-140089-to-release-21.05
git checkout -b backport-140089-to-release-21.05
ancref=$(git merge-base 786b429ace50ce4c65c42646a57d9ff1589ba76f 675e262f5a03eb9aa6b0500434ee30a9d6b882a0)
git cherry-pick -x $ancref..675e262f5a03eb9aa6b0500434ee30a9d6b882a0
```

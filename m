From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: update to 29.1
Date: Sun, 13 Aug 2023 21:24:45 +0000
Message-ID: <247357.c1676466466@nixpkgs.nixlore.dev>
In-Reply-To: <247357@nixpkgs.nixlore.dev>
References: <247357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247357#issuecomment-1676466466
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-247357-to-release-23.05 origin/release-23.05
cd .worktree/backport-247357-to-release-23.05
git checkout -b backport-247357-to-release-23.05
ancref=$(git merge-base 7f65b7ca663050e6ec6612b465547a3fc35c6824 46865e7ab83e93a676dfd52bec3c4c591968ee09)
git cherry-pick -x $ancref..46865e7ab83e93a676dfd52bec3c4c591968ee09
```

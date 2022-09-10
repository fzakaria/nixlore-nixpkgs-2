From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud23: 23.0.8 -> 23.0.9, nextcloud24: 24.0.4 -> 24.0.5
Date: Sat, 10 Sep 2022 22:40:22 +0000
Message-ID: <190646.c1242814965@nixpkgs.nixlore.dev>
In-Reply-To: <190646@nixpkgs.nixlore.dev>
References: <190646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190646#issuecomment-1242814965
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-190646-to-release-22.05 origin/release-22.05
cd .worktree/backport-190646-to-release-22.05
git checkout -b backport-190646-to-release-22.05
ancref=$(git merge-base 0d56eb550697c244df47de2ab6399bd254874d85 f72099e0cdcd90462ac92bb7d9590bf25a67c1fd)
git cherry-pick -x $ancref..f72099e0cdcd90462ac92bb7d9590bf25a67c1fd
```

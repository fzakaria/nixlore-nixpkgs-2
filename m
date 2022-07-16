From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook: 0.4.18 -> 0.4.20
Date: Sat, 16 Jul 2022 17:36:55 +0000
Message-ID: <181644.c1186248334@nixpkgs.nixlore.dev>
In-Reply-To: <181644@nixpkgs.nixlore.dev>
References: <181644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181644#issuecomment-1186248334
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-181644-to-release-22.05 origin/release-22.05
cd .worktree/backport-181644-to-release-22.05
git checkout -b backport-181644-to-release-22.05
ancref=$(git merge-base fc1cc41cf8e057e1a33de48ecea43ffbd8787f63 5dba1015171c072893b31d99bf0ba25c4bbb1d7e)
git cherry-pick -x $ancref..5dba1015171c072893b31d99bf0ba25c4bbb1d7e
```

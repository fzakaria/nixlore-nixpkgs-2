From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: 0.6.16 -> 0.6.17
Date: Thu, 31 Mar 2022 22:10:50 +0000
Message-ID: <163083.c1085177347@nixpkgs.nixlore.dev>
In-Reply-To: <163083@nixpkgs.nixlore.dev>
References: <163083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163083#issuecomment-1085177347
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-163083-to-release-21.11 origin/release-21.11
cd .worktree/backport-163083-to-release-21.11
git checkout -b backport-163083-to-release-21.11
ancref=$(git merge-base 9c0faa255c3a7ab0fb44976da1f4cfed3aba8a44 3a60fe39c58546498670db3fadad9c4f4d4ed4de)
git cherry-pick -x $ancref..3a60fe39c58546498670db3fadad9c4f4d4ed4de
```

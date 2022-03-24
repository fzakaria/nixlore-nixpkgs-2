From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 11.0.7 -> 11.0.9
Date: Thu, 24 Mar 2022 21:34:29 +0000
Message-ID: <164962.c1078405593@nixpkgs.nixlore.dev>
In-Reply-To: <164962@nixpkgs.nixlore.dev>
References: <164962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164962#issuecomment-1078405593
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-164962-to-release-21.11 origin/release-21.11
cd .worktree/backport-164962-to-release-21.11
git checkout -b backport-164962-to-release-21.11
ancref=$(git merge-base 73a4c4972bd757f5c1b1021de3471da6ed34d032 9bffd90af89201264cf02a6e2bf03692750725c3)
git cherry-pick -x $ancref..9bffd90af89201264cf02a6e2bf03692750725c3
```

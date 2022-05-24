From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asterisk: 16.25.1 -> 16.26.1, 18.11.1 -> 18.12.1, 19.3.1 -> 19.4.1
Date: Tue, 24 May 2022 20:01:30 +0000
Message-ID: <174268.c1136377330@nixpkgs.nixlore.dev>
In-Reply-To: <174268@nixpkgs.nixlore.dev>
References: <174268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174268#issuecomment-1136377330
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-174268-to-release-21.11 origin/release-21.11
cd .worktree/backport-174268-to-release-21.11
git checkout -b backport-174268-to-release-21.11
ancref=$(git merge-base 3798f3c16813373b434169d787f871b6276df507 5d62b7f79fc2f2d83259584cc76d5dbf819c7ee2)
git cherry-pick -x $ancref..5d62b7f79fc2f2d83259584cc76d5dbf819c7ee2
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 5.1.2567.66-1 -> 5.1.2567.73-1
Date: Tue, 29 Mar 2022 02:49:16 +0000
Message-ID: <165928.c1081344306@nixpkgs.nixlore.dev>
In-Reply-To: <165928@nixpkgs.nixlore.dev>
References: <165928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165928#issuecomment-1081344306
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-165928-to-release-21.11 origin/release-21.11
cd .worktree/backport-165928-to-release-21.11
git checkout -b backport-165928-to-release-21.11
ancref=$(git merge-base 2bee9330eec329f7eaf2f76b1a6e631572154546 8b5bf9f26494c87f9c55a889afb91d2e20fb8cfe)
git cherry-pick -x $ancref..8b5bf9f26494c87f9c55a889afb91d2e20fb8cfe
```

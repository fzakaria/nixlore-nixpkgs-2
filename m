From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/manual/release-notes/rl-2111: move highlights introduction
Date: Thu, 02 Dec 2021 21:10:47 +0000
Message-ID: <148307.c985003732@nixpkgs.nixlore.dev>
In-Reply-To: <148307@nixpkgs.nixlore.dev>
References: <148307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148307#issuecomment-985003732
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-148307-to-release-21.11 origin/release-21.11
cd .worktree/backport-148307-to-release-21.11
git checkout -b backport-148307-to-release-21.11
ancref=$(git merge-base 80c7745b4e8fae6e533475208fe947b0bcae3cdf 34d4676e9d9d8778523235e52b9e9c5bd1f8d6d9)
git cherry-pick -x $ancref..34d4676e9d9d8778523235e52b9e9c5bd1f8d6d9
```

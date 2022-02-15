From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.6.12 -> 1.6.14
Date: Tue, 15 Feb 2022 14:52:39 +0000
Message-ID: <159575.c1040365478@nixpkgs.nixlore.dev>
In-Reply-To: <159575@nixpkgs.nixlore.dev>
References: <159575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159575#issuecomment-1040365478
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-159575-to-release-21.11 origin/release-21.11
cd .worktree/backport-159575-to-release-21.11
git checkout -b backport-159575-to-release-21.11
ancref=$(git merge-base af35bc1c34a4d11d74c785b9912a55d59a834b6a 853c6ca71b22bf08b02e0560592d34b0b5d0d337)
git cherry-pick -x $ancref..853c6ca71b22bf08b02e0560592d34b0b5d0d337
```

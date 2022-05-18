From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib.types.functionTo` type merging and docs
Date: Wed, 18 May 2022 13:29:50 +0000
Message-ID: <172813.c1130020410@nixpkgs.nixlore.dev>
In-Reply-To: <172813@nixpkgs.nixlore.dev>
References: <172813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172813#issuecomment-1130020410
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-172813-to-release-21.11 origin/release-21.11
cd .worktree/backport-172813-to-release-21.11
git checkout -b backport-172813-to-release-21.11
ancref=$(git merge-base d999ca3e08b053b80d4e52e700a4627e692479eb 0b02135d3bdf49f9154f60e7a4c9d54d5e0ee70d)
git cherry-pick -x $ancref..0b02135d3bdf49f9154f60e7a4c9d54d5e0ee70d
```

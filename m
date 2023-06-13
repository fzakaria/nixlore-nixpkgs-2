From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 0.0.264 -> 0.0.273
Date: Tue, 13 Jun 2023 17:37:37 +0000
Message-ID: <221896.c1589749242@nixpkgs.nixlore.dev>
In-Reply-To: <221896@nixpkgs.nixlore.dev>
References: <221896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221896#issuecomment-1589749242
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-221896-to-release-22.11 origin/release-22.11
cd .worktree/backport-221896-to-release-22.11
git checkout -b backport-221896-to-release-22.11
ancref=$(git merge-base c60afb9cbe3390e7b57f1dd553774e79864cea4d 7f079e028ea94fc939826a2df86b0401fbc8ccce)
git cherry-pick -x $ancref..7f079e028ea94fc939826a2df86b0401fbc8ccce
```

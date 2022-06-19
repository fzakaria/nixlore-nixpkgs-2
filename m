From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.7.7 -> 0.4.7.8
Date: Sun, 19 Jun 2022 19:02:32 +0000
Message-ID: <178223.c1159793417@nixpkgs.nixlore.dev>
In-Reply-To: <178223@nixpkgs.nixlore.dev>
References: <178223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178223#issuecomment-1159793417
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-178223-to-release-21.11 origin/release-21.11
cd .worktree/backport-178223-to-release-21.11
git checkout -b backport-178223-to-release-21.11
ancref=$(git merge-base 0fcb7894781b5542993c0f8ce05ee6d9ea68e924 e339c5a0416bd87d35dc0c4aa1d1b4cd18cd2682)
git cherry-pick -x $ancref..e339c5a0416bd87d35dc0c4aa1d1b4cd18cd2682
```

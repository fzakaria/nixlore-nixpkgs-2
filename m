From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-61 -> 7.1.0-62
Date: Mon, 13 Feb 2023 11:50:10 +0000
Message-ID: <216065.c1427809537@nixpkgs.nixlore.dev>
In-Reply-To: <216065@nixpkgs.nixlore.dev>
References: <216065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216065#issuecomment-1427809537
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-216065-to-release-22.11 origin/release-22.11
cd .worktree/backport-216065-to-release-22.11
git checkout -b backport-216065-to-release-22.11
ancref=$(git merge-base 478d85c72b2b093e77e8abe63629da834a5c22d0 6ab66c744ffaf54951a2054f20501fc312a8d02e)
git cherry-pick -x $ancref..6ab66c744ffaf54951a2054f20501fc312a8d02e
```

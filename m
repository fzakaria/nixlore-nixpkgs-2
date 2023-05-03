From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: 6.1.1 -> 6.2; wordpress6_2: init
Date: Wed, 03 May 2023 13:35:34 +0000
Message-ID: <229654.c1533042277@nixpkgs.nixlore.dev>
In-Reply-To: <229654@nixpkgs.nixlore.dev>
References: <229654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229654#issuecomment-1533042277
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-229654-to-release-22.11 origin/release-22.11
cd .worktree/backport-229654-to-release-22.11
git checkout -b backport-229654-to-release-22.11
ancref=$(git merge-base 738d35662cafa896f5400bc0baabea9b2fe10245 9679582652277b2f556eeda13e9207ffd2023964)
git cherry-pick -x $ancref..9679582652277b2f556eeda13e9207ffd2023964
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_6: 6.0.405 -> 6.0.406
Date: Mon, 06 Mar 2023 21:36:20 +0000
Message-ID: <216498.c1457037305@nixpkgs.nixlore.dev>
In-Reply-To: <216498@nixpkgs.nixlore.dev>
References: <216498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216498#issuecomment-1457037305
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-216498-to-release-22.11 origin/release-22.11
cd .worktree/backport-216498-to-release-22.11
git checkout -b backport-216498-to-release-22.11
ancref=$(git merge-base 6e0ac25ec83b2a4c007f231f0bdb7f0afd094c26 7d0299eaf38e8e145fd6429d5f224bc9e64399d6)
git cherry-pick -x $ancref..7d0299eaf38e8e145fd6429d5f224bc9e64399d6
```

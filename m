From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.dbaeumer.vscode-eslint: 2.2.6 -> 2.4.0
Date: Tue, 13 Jun 2023 17:37:10 +0000
Message-ID: <221316.c1589748688@nixpkgs.nixlore.dev>
In-Reply-To: <221316@nixpkgs.nixlore.dev>
References: <221316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221316#issuecomment-1589748688
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-221316-to-release-22.11 origin/release-22.11
cd .worktree/backport-221316-to-release-22.11
git checkout -b backport-221316-to-release-22.11
ancref=$(git merge-base 4259097351ae188dcf3af3a31036416fc5c6e05e b0092a99620f023397c7536ec7190d72828654b4)
git cherry-pick -x $ancref..b0092a99620f023397c7536ec7190d72828654b4
```

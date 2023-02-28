From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 4.5.1 -> 4.5.2
Date: Tue, 28 Feb 2023 17:24:41 +0000
Message-ID: <218773.c1448576604@nixpkgs.nixlore.dev>
In-Reply-To: <218773@nixpkgs.nixlore.dev>
References: <218773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218773#issuecomment-1448576604
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-218773-to-release-22.11 origin/release-22.11
cd .worktree/backport-218773-to-release-22.11
git checkout -b backport-218773-to-release-22.11
ancref=$(git merge-base da2b9ece3dce85f67abfb4ad8b62d8e39bb01923 d0c6fa6d4e09fa8a946ef81a836635ded8abded3)
git cherry-pick -x $ancref..d0c6fa6d4e09fa8a946ef81a836635ded8abded3
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2022.6.22.1 -> 2022.6.29
Date: Wed, 29 Jun 2022 06:44:59 +0000
Message-ID: <179520.c1169596295@nixpkgs.nixlore.dev>
In-Reply-To: <179520@nixpkgs.nixlore.dev>
References: <179520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179520#issuecomment-1169596295
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-179520-to-release-21.11 origin/release-21.11
cd .worktree/backport-179520-to-release-21.11
git checkout -b backport-179520-to-release-21.11
ancref=$(git merge-base cf3ab54b4afe2b7477faa1dd0b65bf74c055d70c 910a91e05c89d6aeecb5b947dcfefda4c9e4e617)
git cherry-pick -x $ancref..910a91e05c89d6aeecb5b947dcfefda4c9e4e617
```

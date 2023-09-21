From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 6.30.2 -> 6.31.0, signal-desktop-beta: 6.31.0-beta.1 -> 6.32.0-beta.1
Date: Thu, 21 Sep 2023 14:24:31 +0000
Message-ID: <256435.c1729690360@nixpkgs.nixlore.dev>
In-Reply-To: <256435@nixpkgs.nixlore.dev>
References: <256435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256435#issuecomment-1729690360
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-256435-to-release-23.05 origin/release-23.05
cd .worktree/backport-256435-to-release-23.05
git checkout -b backport-256435-to-release-23.05
ancref=$(git merge-base 28c306a5ce8910b9ed688d672d7224131ea34f94 4f6b3ac83018238ea3940c1a1f208669cf1331a3)
git cherry-pick -x $ancref..4f6b3ac83018238ea3940c1a1f208669cf1331a3
```

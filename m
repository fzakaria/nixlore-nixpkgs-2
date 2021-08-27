From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.13.12-zen1 -> 5.13.13-zen1
Date: Fri, 27 Aug 2021 18:01:58 +0000
Message-ID: <135820.c907377212@nixpkgs.nixlore.dev>
In-Reply-To: <135820@nixpkgs.nixlore.dev>
References: <135820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135820#issuecomment-907377212
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-135820-to-release-21.05 origin/release-21.05
cd .worktree/backport-135820-to-release-21.05
git checkout -b backport-135820-to-release-21.05
ancref=$(git merge-base 55f48acce624ba446d45264eb5a2525ed0b4a003 093349c14ef3b8985154d878d793a3b7a7292eff)
git cherry-pick -x $ancref..093349c14ef3b8985154d878d793a3b7a7292eff
```

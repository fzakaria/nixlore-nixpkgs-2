From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Updated discord-ptb and discord-canary
Date: Wed, 22 Sep 2021 21:19:57 +0000
Message-ID: <139009.c925339185@nixpkgs.nixlore.dev>
In-Reply-To: <139009@nixpkgs.nixlore.dev>
References: <139009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139009#issuecomment-925339185
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-139009-to-release-21.05 origin/release-21.05
cd .worktree/backport-139009-to-release-21.05
git checkout -b backport-139009-to-release-21.05
ancref=$(git merge-base 81a4a694d141094540b08664f8229279658c3a95 70ba7942665635af97fb161c910d9b24cad8174e)
git cherry-pick -x $ancref..70ba7942665635af97fb161c910d9b24cad8174e
```

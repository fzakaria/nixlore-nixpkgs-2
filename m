From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corerad: 0.3.4 -> 1.0.0
Date: Wed, 02 Feb 2022 15:08:30 +0000
Message-ID: <157594.c1028035972@nixpkgs.nixlore.dev>
In-Reply-To: <157594@nixpkgs.nixlore.dev>
References: <157594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157594#issuecomment-1028035972
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-157594-to-release-21.11 origin/release-21.11
cd .worktree/backport-157594-to-release-21.11
git checkout -b backport-157594-to-release-21.11
ancref=$(git merge-base 67cc0b103ab45ca2babb97d96e26d50dd0061644 3022a283d0e081d583cf9ec99b49ed857115951c)
git cherry-pick -x $ancref..3022a283d0e081d583cf9ec99b49ed857115951c
```

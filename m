From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: use emulator from the path that makes it find qemu
Date: Tue, 06 Dec 2022 21:53:34 +0000
Message-ID: <202088.c1340058936@nixpkgs.nixlore.dev>
In-Reply-To: <202088@nixpkgs.nixlore.dev>
References: <202088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202088#issuecomment-1340058936
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-202088-to-release-22.11 origin/release-22.11
cd .worktree/backport-202088-to-release-22.11
git checkout -b backport-202088-to-release-22.11
ancref=$(git merge-base f75ebf5894b435f8842152bb50e65fb67e93584d 3799540f9f1aa71daf72cb326dd161194a21982f)
git cherry-pick -x $ancref..3799540f9f1aa71daf72cb326dd161194a21982f
```

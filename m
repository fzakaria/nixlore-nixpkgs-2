From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: 20230625 -> unstable-2023-07-24
Date: Tue, 25 Jul 2023 06:18:06 +0000
Message-ID: <245305.c1649191339@nixpkgs.nixlore.dev>
In-Reply-To: <245305@nixpkgs.nixlore.dev>
References: <245305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245305#issuecomment-1649191339
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-245305-to-release-23.05 origin/release-23.05
cd .worktree/backport-245305-to-release-23.05
git checkout -b backport-245305-to-release-23.05
ancref=$(git merge-base 5c1906aa2526facc27f04e4165afd2dee6194551 0c75a062bb27b20fc6003e4f7f8a4f093ed80676)
git cherry-pick -x $ancref..0c75a062bb27b20fc6003e4f7f8a4f093ed80676
```

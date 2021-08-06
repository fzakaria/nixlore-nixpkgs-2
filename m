From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 6.2.7 -> 6.2.8
Date: Fri, 06 Aug 2021 09:23:58 +0000
Message-ID: <132654.c894129969@nixpkgs.nixlore.dev>
In-Reply-To: <132654@nixpkgs.nixlore.dev>
References: <132654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132654#issuecomment-894129969
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-132654-to-release-21.05 origin/release-21.05
cd .worktree/backport-132654-to-release-21.05
git checkout -b backport-132654-to-release-21.05
ancref=$(git merge-base e0fae50802ff0049636c8aa8d8b719d11ab363bd 7614ffb774c25674ddee5a7ffc5d4f7d7d047e4b)
git cherry-pick -x $ancref..7614ffb774c25674ddee5a7ffc5d4f7d7d047e4b
```

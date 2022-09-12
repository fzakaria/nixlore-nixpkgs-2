From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendrite: 0.9.6 -> 0.9.8
Date: Mon, 12 Sep 2022 20:44:13 +0000
Message-ID: <190932.c1244434334@nixpkgs.nixlore.dev>
In-Reply-To: <190932@nixpkgs.nixlore.dev>
References: <190932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190932#issuecomment-1244434334
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-190932-to-release-22.05 origin/release-22.05
cd .worktree/backport-190932-to-release-22.05
git checkout -b backport-190932-to-release-22.05
ancref=$(git merge-base e449f76a1f333c96f9494bd28a7fcd3b40b563c6 d57c2814307e4670feb7e646796c3f57bce018e5)
git cherry-pick -x $ancref..d57c2814307e4670feb7e646796c3f57bce018e5
```

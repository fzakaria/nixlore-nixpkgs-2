From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evolution: 3.44.3 -> 3.44.4
Date: Fri, 26 Aug 2022 04:15:43 +0000
Message-ID: <188298.c1228032917@nixpkgs.nixlore.dev>
In-Reply-To: <188298@nixpkgs.nixlore.dev>
References: <188298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188298#issuecomment-1228032917
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-188298-to-release-22.05 origin/release-22.05
cd .worktree/backport-188298-to-release-22.05
git checkout -b backport-188298-to-release-22.05
ancref=$(git merge-base 6943487ddeb6dd9c24cca8556d0f823d038a7b0f 0414c7e0742614bbd4de6200e060dc7a7aaeaf9d)
git cherry-pick -x $ancref..0414c7e0742614bbd4de6200e060dc7a7aaeaf9d
```

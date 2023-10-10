From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.5.5 -> 1.5.6
Date: Tue, 10 Oct 2023 20:28:51 +0000
Message-ID: <260250.c1756175987@nixpkgs.nixlore.dev>
In-Reply-To: <260250@nixpkgs.nixlore.dev>
References: <260250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260250#issuecomment-1756175987
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-260250-to-release-23.05 origin/release-23.05
cd .worktree/backport-260250-to-release-23.05
git checkout -b backport-260250-to-release-23.05
ancref=$(git merge-base 97ec5b4c089d3d6636e2292c3ecf3e24913bb0af 8d2f126b919562969ba1682b3604edcfc84b6a03)
git cherry-pick -x $ancref..8d2f126b919562969ba1682b3604edcfc84b6a03
```

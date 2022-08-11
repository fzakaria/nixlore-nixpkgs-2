From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: do not set HARECACHE on the setup hook
Date: Thu, 11 Aug 2022 22:56:24 +0000
Message-ID: <186146.c1212572476@nixpkgs.nixlore.dev>
In-Reply-To: <186146@nixpkgs.nixlore.dev>
References: <186146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186146#issuecomment-1212572476
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-186146-to-release-22.05 origin/release-22.05
cd .worktree/backport-186146-to-release-22.05
git checkout -b backport-186146-to-release-22.05
ancref=$(git merge-base 205b8c9ea1518805060157d9ce6e66efcb452a16 a0165ee168c2f945b367261164e657b43956c7f2)
git cherry-pick -x $ancref..a0165ee168c2f945b367261164e657b43956c7f2
```

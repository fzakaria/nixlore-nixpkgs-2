From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clhep: init at 2.4.5.3
Date: Fri, 05 Aug 2022 03:07:46 +0000
Message-ID: <181777.c1205993655@nixpkgs.nixlore.dev>
In-Reply-To: <181777@nixpkgs.nixlore.dev>
References: <181777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181777#issuecomment-1205993655
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-181777-to-release-22.05 origin/release-22.05
cd .worktree/backport-181777-to-release-22.05
git checkout -b backport-181777-to-release-22.05
ancref=$(git merge-base 1715c13faa2632c0157435babda955fbc3e27cd7 8d10015d3a99f1978805a8e4f6848a8ebbe16176)
git cherry-pick -x $ancref..8d10015d3a99f1978805a8e4f6848a8ebbe16176
```

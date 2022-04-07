From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.23.0 -> 4.25.0
Date: Thu, 07 Apr 2022 06:29:18 +0000
Message-ID: <167280.c1091128744@nixpkgs.nixlore.dev>
In-Reply-To: <167280@nixpkgs.nixlore.dev>
References: <167280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167280#issuecomment-1091128744
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-167280-to-release-21.11 origin/release-21.11
cd .worktree/backport-167280-to-release-21.11
git checkout -b backport-167280-to-release-21.11
ancref=$(git merge-base 916017997c5b67d4e82045b190775a6afd53299e d6bc67cf96912aaff3dd1eef3c00359b72999464)
git cherry-pick -x $ancref..d6bc67cf96912aaff3dd1eef3c00359b72999464
```

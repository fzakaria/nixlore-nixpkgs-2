From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psi-plus: 1.5.1615 -> 1.5.1618
Date: Thu, 05 May 2022 13:11:23 +0000
Message-ID: <167440.c1118531004@nixpkgs.nixlore.dev>
In-Reply-To: <167440@nixpkgs.nixlore.dev>
References: <167440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167440#issuecomment-1118531004
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-167440-to-release-21.11 origin/release-21.11
cd .worktree/backport-167440-to-release-21.11
git checkout -b backport-167440-to-release-21.11
ancref=$(git merge-base e29253ad9b847873fa8c5d736a45951d67623eef 76591b5b62275ed19e86353c2c6c91e0267dfc15)
git cherry-pick -x $ancref..76591b5b62275ed19e86353c2c6c91e0267dfc15
```

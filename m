From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.11.{1.8356,3.3882} -> 5.11.{9.10046,10.4400}
Date: Tue, 30 Aug 2022 08:39:37 +0000
Message-ID: <188774.c1231352951@nixpkgs.nixlore.dev>
In-Reply-To: <188774@nixpkgs.nixlore.dev>
References: <188774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188774#issuecomment-1231352951
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-188774-to-release-22.05 origin/release-22.05
cd .worktree/backport-188774-to-release-22.05
git checkout -b backport-188774-to-release-22.05
ancref=$(git merge-base b03fa835e826888d610d749352e3e76d0193f619 7aabe71f78e3267d241ccca2cd10d68e9506359f)
git cherry-pick -x $ancref..7aabe71f78e3267d241ccca2cd10d68e9506359f
```

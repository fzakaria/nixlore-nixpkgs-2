From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtensor: init at 0.23.10
Date: Fri, 02 Jul 2021 04:01:36 +0000
Message-ID: <125638.c872694905@nixpkgs.nixlore.dev>
In-Reply-To: <125638@nixpkgs.nixlore.dev>
References: <125638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125638#issuecomment-872694905
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-125638-to-release-21.05 origin/release-21.05
cd .worktree/backport-125638-to-release-21.05
git checkout -b backport-125638-to-release-21.05
ancref=$(git merge-base b096b6d308ddbb168078343bdbf75f91d0bd27ff d02e973ed2c53bbaf19e8704f14ec35f7981de3b)
git cherry-pick -x $ancref..d02e973ed2c53bbaf19e8704f14ec35f7981de3b
```

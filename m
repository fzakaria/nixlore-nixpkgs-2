From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotdl: 4.2.0 -> 4.2.1
Date: Sun, 17 Sep 2023 18:05:52 +0000
Message-ID: <255569.c1722532513@nixpkgs.nixlore.dev>
In-Reply-To: <255569@nixpkgs.nixlore.dev>
References: <255569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255569#issuecomment-1722532513
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255569-to-release-23.05 origin/release-23.05
cd .worktree/backport-255569-to-release-23.05
git checkout -b backport-255569-to-release-23.05
ancref=$(git merge-base 59e3ceebffcaaea038062d5365fc64e0dd39da4f c18a0599a8c7436800cd99d4d104cb9c326c1029)
git cherry-pick -x $ancref..c18a0599a8c7436800cd99d4d104cb9c326c1029
```

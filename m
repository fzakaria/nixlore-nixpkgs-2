From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-runner: 14.5.0 -> 14.5.2
Date: Mon, 13 Dec 2021 07:56:57 +0000
Message-ID: <150201.c992198878@nixpkgs.nixlore.dev>
In-Reply-To: <150201@nixpkgs.nixlore.dev>
References: <150201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150201#issuecomment-992198878
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-150201-to-release-21.05 origin/release-21.05
cd .worktree/backport-150201-to-release-21.05
git checkout -b backport-150201-to-release-21.05
ancref=$(git merge-base 53bead6290c67d753fac82a23a3cb6f16c375b0d bc5fcddcd78d23d753b4261a5322e26d2b784472)
git cherry-pick -x $ancref..bc5fcddcd78d23d753b4261a5322e26d2b784472
```

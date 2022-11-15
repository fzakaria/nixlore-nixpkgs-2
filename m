From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-unwrapped: 106.0.5 -> 107.0
Date: Tue, 15 Nov 2022 15:09:39 +0000
Message-ID: <201201.c1315448028@nixpkgs.nixlore.dev>
In-Reply-To: <201201@nixpkgs.nixlore.dev>
References: <201201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201201#issuecomment-1315448028
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-201201-to-release-22.05 origin/release-22.05
cd .worktree/backport-201201-to-release-22.05
git checkout -b backport-201201-to-release-22.05
ancref=$(git merge-base a82e6b5dae5b338568dec9cbe102a7be6d52e544 22dafab6506524031abbbf4c40b7610191cd314e)
git cherry-pick -x $ancref..22dafab6506524031abbbf4c40b7610191cd314e
```

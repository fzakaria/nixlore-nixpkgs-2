From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 7.10.3 -> 7.10.5
Date: Wed, 20 Sep 2023 04:14:09 +0000
Message-ID: <255972.c1726932529@nixpkgs.nixlore.dev>
In-Reply-To: <255972@nixpkgs.nixlore.dev>
References: <255972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255972#issuecomment-1726932529
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255972-to-release-23.05 origin/release-23.05
cd .worktree/backport-255972-to-release-23.05
git checkout -b backport-255972-to-release-23.05
ancref=$(git merge-base 84863007421fe887aec1d2e9600aa1e436fd98d7 a62cc898e35600208d688c707a1fbf882444fb6c)
git cherry-pick -x $ancref..a62cc898e35600208d688c707a1fbf882444fb6c
```

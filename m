From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediaelch: fix loading of libmediainfo
Date: Thu, 17 Feb 2022 14:36:17 +0000
Message-ID: <160200.c1043015989@nixpkgs.nixlore.dev>
In-Reply-To: <160200@nixpkgs.nixlore.dev>
References: <160200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160200#issuecomment-1043015989
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-160200-to-release-21.11 origin/release-21.11
cd .worktree/backport-160200-to-release-21.11
git checkout -b backport-160200-to-release-21.11
ancref=$(git merge-base 59e6eceb2e5b61038c17371426e0ae6aec504d8e 64d9b62ab94116b675d10b2e8e1206d514253796)
git cherry-pick -x $ancref..64d9b62ab94116b675d10b2e8e1206d514253796
```

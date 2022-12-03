From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgamin4: 6.16 -> 6.17
Date: Sat, 03 Dec 2022 14:31:21 +0000
Message-ID: <204260.c1336171806@nixpkgs.nixlore.dev>
In-Reply-To: <204260@nixpkgs.nixlore.dev>
References: <204260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204260#issuecomment-1336171806
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-204260-to-release-22.11 origin/release-22.11
cd .worktree/backport-204260-to-release-22.11
git checkout -b backport-204260-to-release-22.11
ancref=$(git merge-base 61a8a98e6d557e6dd7ed0cdb54c3a3e3bbc5e25c 87f13e014268d469503d76a77ac7da6862b232b3)
git cherry-pick -x $ancref..87f13e014268d469503d76a77ac7da6862b232b3
```

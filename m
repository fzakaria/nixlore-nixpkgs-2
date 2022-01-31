From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: fix mincore filtering
Date: Mon, 31 Jan 2022 14:00:48 +0000
Message-ID: <148695.c1025767671@nixpkgs.nixlore.dev>
In-Reply-To: <148695@nixpkgs.nixlore.dev>
References: <148695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148695#issuecomment-1025767671
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-148695-to-release-21.11 origin/release-21.11
cd .worktree/backport-148695-to-release-21.11
git checkout -b backport-148695-to-release-21.11
ancref=$(git merge-base 4897a1ed6ff89ed98e06df06cf4c6c98723ec568 fd382c011a8c52b6b77f59ce2d686d9d72f7cc87)
git cherry-pick -x $ancref..fd382c011a8c52b6b77f59ce2d686d9d72f7cc87
```

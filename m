From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: fix mtu after switching netns.
Date: Tue, 13 Jun 2023 17:35:27 +0000
Message-ID: <219549.c1589746602@nixpkgs.nixlore.dev>
In-Reply-To: <219549@nixpkgs.nixlore.dev>
References: <219549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219549#issuecomment-1589746602
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-219549-to-release-22.11 origin/release-22.11
cd .worktree/backport-219549-to-release-22.11
git checkout -b backport-219549-to-release-22.11
ancref=$(git merge-base 707a47116598f3c68dd0a453f7df2482e385d539 5a4dc2128ecd469ea09415d8461ea0601e2b0500)
git cherry-pick -x $ancref..5a4dc2128ecd469ea09415d8461ea0601e2b0500
```

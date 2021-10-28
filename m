From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swaylock-fancy: 2020-02-22 -> 2021-10-11
Date: Thu, 28 Oct 2021 19:15:25 +0000
Message-ID: <142337.c954128104@nixpkgs.nixlore.dev>
In-Reply-To: <142337@nixpkgs.nixlore.dev>
References: <142337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142337#issuecomment-954128104
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-142337-to-release-21.05 origin/release-21.05
cd .worktree/backport-142337-to-release-21.05
git checkout -b backport-142337-to-release-21.05
ancref=$(git merge-base d6ba4b80e6c5d8fb4905e323fbd3e44afe3a8011 80b0ad667f8c1b80790f07661e9f0b172b32923c)
git cherry-pick -x $ancref..80b0ad667f8c1b80790f07661e9f0b172b32923c
```

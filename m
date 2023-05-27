From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: 4.4.3 -> 4.4.4
Date: Sat, 27 May 2023 14:58:47 +0000
Message-ID: <233972.c1565468562@nixpkgs.nixlore.dev>
In-Reply-To: <233972@nixpkgs.nixlore.dev>
References: <233972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233972#issuecomment-1565468562
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-23.05
git worktree add -d .worktree/backport-233972-to-staging-23.05 origin/staging-23.05
cd .worktree/backport-233972-to-staging-23.05
git checkout -b backport-233972-to-staging-23.05
ancref=$(git merge-base 255911fcb9a8709d5e36ea583b460435cd35279c ea5c5d44dbe2a399e8ab6df2d9b8fac3c7f49d6b)
git cherry-pick -x $ancref..ea5c5d44dbe2a399e8ab6df2d9b8fac3c7f49d6b
```

From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 15.6.0 -> 15.6.1
Date: Thu, 01 Dec 2022 16:42:00 +0000
Message-ID: <203868.c1334048217@nixpkgs.nixlore.dev>
In-Reply-To: <203868@nixpkgs.nixlore.dev>
References: <203868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203868#issuecomment-1334048217
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).
> 
> Please cherry-pick the changes locally.
> 
> ```shell
> git fetch origin release-22.11
> git worktree add -d .worktree/backport-203868-to-release-22.11 origin/release-22.11
> cd .worktree/backport-203868-to-release-22.11
> git checkout -b backport-203868-to-release-22.11
> ancref=$(git merge-base 38e591dd05ffc8bdf79dc752ba78b05e370416fa 4ac49afb5bbdf7f46df83a4cc775df68cc903ca6)
> git cherry-pick -x $ancref..4ac49afb5bbdf7f46df83a4cc775df68cc903ca6
> ```

Backport to `release-22.11` would be very nice

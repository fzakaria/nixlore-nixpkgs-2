From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-utils: 1.2 -> 2.0
Date: Tue, 08 Feb 2022 11:38:20 +0000
Message-ID: <157761.c1032514066@nixpkgs.nixlore.dev>
In-Reply-To: <157761@nixpkgs.nixlore.dev>
References: <157761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157761#issuecomment-1032514066
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-157761-to-release-21.11 origin/release-21.11
cd .worktree/backport-157761-to-release-21.11
git checkout -b backport-157761-to-release-21.11
ancref=$(git merge-base 9ed44340aeaf93b872be374a8971b451966fc79d 653a3e4ed053bdf7ebc24eb44145ab551646e16e)
git cherry-pick -x $ancref..653a3e4ed053bdf7ebc24eb44145ab551646e16e
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/amazon-ssm-agent: fix missing seelog.xml file
Date: Sun, 19 Nov 2023 23:56:28 +0000
Message-ID: <258036.c1818021486@nixpkgs.nixlore.dev>
In-Reply-To: <258036@nixpkgs.nixlore.dev>
References: <258036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258036#issuecomment-1818021486
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-258036-to-release-23.05 origin/release-23.05
cd .worktree/backport-258036-to-release-23.05
git switch --create backport-258036-to-release-23.05
git cherry-pick -x 3dd50eaa8ff6dff42837b8f5ae45106bdeb35d8f 4f7eab6de1fb2c3abee2b0fd7cc503752f60270a
```

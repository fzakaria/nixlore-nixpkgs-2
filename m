From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subsurface: add dependencies for transports
Date: Tue, 13 Jun 2023 17:37:45 +0000
Message-ID: <222037.c1589749435@nixpkgs.nixlore.dev>
In-Reply-To: <222037@nixpkgs.nixlore.dev>
References: <222037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222037#issuecomment-1589749435
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-222037-to-release-22.11 origin/release-22.11
cd .worktree/backport-222037-to-release-22.11
git checkout -b backport-222037-to-release-22.11
ancref=$(git merge-base 7f55ff0b2104d2867b88ffe1784b595aace3ff0f af4e12adb785c10892c61a1244bf86694c82782d)
git cherry-pick -x $ancref..af4e12adb785c10892c61a1244bf86694c82782d
```

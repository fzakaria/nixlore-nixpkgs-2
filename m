From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/supergfxd: make config file read/write
Date: Thu, 29 Dec 2022 13:04:41 +0000
Message-ID: <208220.c1367305312@nixpkgs.nixlore.dev>
In-Reply-To: <208220@nixpkgs.nixlore.dev>
References: <208220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208220#issuecomment-1367305312
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-208220-to-release-22.11 origin/release-22.11
cd .worktree/backport-208220-to-release-22.11
git checkout -b backport-208220-to-release-22.11
ancref=$(git merge-base 5affcefe9b9c38c170ac67df6bb778c3bd5d926a 25bb55495b38f70715bbaabf88ef45d50cbd7e8b)
git cherry-pick -x $ancref..25bb55495b38f70715bbaabf88ef45d50cbd7e8b
```

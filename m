From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/systemd-initrd-vconsole: fix test and improve reliability
Date: Thu, 15 Jun 2023 18:41:43 +0000
Message-ID: <237840.c1593556453@nixpkgs.nixlore.dev>
In-Reply-To: <237840@nixpkgs.nixlore.dev>
References: <237840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237840#issuecomment-1593556453
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-237840-to-release-23.05 origin/release-23.05
cd .worktree/backport-237840-to-release-23.05
git checkout -b backport-237840-to-release-23.05
ancref=$(git merge-base 686111b8a6a8ab96afa5c2cd50b0787dc7c9ccf6 9fb9774d9362f455683089f7615e0bf43000431a)
git cherry-pick -x $ancref..9fb9774d9362f455683089f7615e0bf43000431a
```

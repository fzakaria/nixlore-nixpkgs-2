From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Linux kernel updates 2023-01-02
Date: Mon, 02 Jan 2023 14:42:25 +0000
Message-ID: <208735.c1369002365@nixpkgs.nixlore.dev>
In-Reply-To: <208735@nixpkgs.nixlore.dev>
References: <208735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208735#issuecomment-1369002365
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-208735-to-release-22.11 origin/release-22.11
cd .worktree/backport-208735-to-release-22.11
git checkout -b backport-208735-to-release-22.11
ancref=$(git merge-base 776bc0a8a5f2987c5b8fc182f1e606bff08eaf4f 7cecdb94d1f8dd45c299331a4a4cc29356af48b8)
git cherry-pick -x $ancref..7cecdb94d1f8dd45c299331a4a4cc29356af48b8
```

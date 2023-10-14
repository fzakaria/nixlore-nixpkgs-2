From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptime-kuma: 1.23.2 -> 1.23.3
Date: Sat, 14 Oct 2023 12:39:00 +0000
Message-ID: <260183.c1762883906@nixpkgs.nixlore.dev>
In-Reply-To: <260183@nixpkgs.nixlore.dev>
References: <260183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260183#issuecomment-1762883906
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-260183-to-release-23.05 origin/release-23.05
cd .worktree/backport-260183-to-release-23.05
git checkout -b backport-260183-to-release-23.05
ancref=$(git merge-base c74fd1b820c24ebe1065af1cabbe2b6a4c86641d 4539770a466c35a2b3ce9db3bf3c674d2eb632fe)
git cherry-pick -x $ancref..4539770a466c35a2b3ce9db3bf3c674d2eb632fe
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: update
Date: Fri, 06 Jan 2023 17:13:43 +0000
Message-ID: <208247.c1373909474@nixpkgs.nixlore.dev>
In-Reply-To: <208247@nixpkgs.nixlore.dev>
References: <208247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208247#issuecomment-1373909474
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-208247-to-release-22.11 origin/release-22.11
cd .worktree/backport-208247-to-release-22.11
git checkout -b backport-208247-to-release-22.11
ancref=$(git merge-base 0dcf2ad93d93d0cba20f8517689267abc33014a6 2a31c36f3e01a2fbb4bd4cd2ef2ad442a376b891)
git cherry-pick -x $ancref..2a31c36f3e01a2fbb4bd4cd2ef2ad442a376b891
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysdig: fix build
Date: Tue, 13 Jun 2023 05:51:22 +0000
Message-ID: <237045.c1588588445@nixpkgs.nixlore.dev>
In-Reply-To: <237045@nixpkgs.nixlore.dev>
References: <237045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237045#issuecomment-1588588445
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-237045-to-release-23.05 origin/release-23.05
cd .worktree/backport-237045-to-release-23.05
git checkout -b backport-237045-to-release-23.05
ancref=$(git merge-base 3bfd1d9f532e02bcc3b4b572ab5413b787b8a0b8 6c771643775d33efb50e4ac8b38b48041a783c5c)
git cherry-pick -x $ancref..6c771643775d33efb50e4ac8b38b48041a783c5c
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Kernel updates for 2023-06-14
Date: Wed, 14 Jun 2023 16:38:33 +0000
Message-ID: <237784.c1591624353@nixpkgs.nixlore.dev>
In-Reply-To: <237784@nixpkgs.nixlore.dev>
References: <237784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237784#issuecomment-1591624353
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-237784-to-release-22.11 origin/release-22.11
cd .worktree/backport-237784-to-release-22.11
git checkout -b backport-237784-to-release-22.11
ancref=$(git merge-base 0b62a4642d074926e94018aff3d707af5302da6f 3bc51b29e6a842a0df1c2ce48b57f36561210929)
git cherry-pick -x $ancref..3bc51b29e6a842a0df1c2ce48b57f36561210929
```

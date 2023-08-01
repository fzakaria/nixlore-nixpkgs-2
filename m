From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{desktop,web}: 1.11.36 -> 1.11.37
Date: Tue, 01 Aug 2023 19:51:48 +0000
Message-ID: <246606.c1660983272@nixpkgs.nixlore.dev>
In-Reply-To: <246606@nixpkgs.nixlore.dev>
References: <246606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246606#issuecomment-1660983272
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-246606-to-release-23.05 origin/release-23.05
cd .worktree/backport-246606-to-release-23.05
git checkout -b backport-246606-to-release-23.05
ancref=$(git merge-base 4f8b33b1a8845001a436c78db4d53491b013f750 93e5d6d22032075bbbcda27b57a9814704b395eb)
git cherry-pick -x $ancref..93e5d6d22032075bbbcda27b57a9814704b395eb
```

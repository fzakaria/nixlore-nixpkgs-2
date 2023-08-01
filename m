From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox-{,bin-}unwrapped: 115.0.3 -> 116.0; firefox-esr-102-unwrapped: 102.13.0esr -> 102.14.0esr; firefox-esr-115-unwrapped: 115.0.3esr -> 115.1.0esr
Date: Tue, 01 Aug 2023 11:40:03 +0000
Message-ID: <246454.c1660140931@nixpkgs.nixlore.dev>
In-Reply-To: <246454@nixpkgs.nixlore.dev>
References: <246454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246454#issuecomment-1660140931
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-246454-to-release-23.05 origin/release-23.05
cd .worktree/backport-246454-to-release-23.05
git checkout -b backport-246454-to-release-23.05
ancref=$(git merge-base 6d634ba3152f781f5efcc84be8a44a49d5d4305f ea0e99fa2681d9fb2a4d4d6b42ba16fe630e5125)
git cherry-pick -x $ancref..ea0e99fa2681d9fb2a4d4d6b42ba16fe630e5125
```

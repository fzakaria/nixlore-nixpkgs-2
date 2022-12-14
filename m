From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox*: 107.0.1 -> 108.0; firefox-esr-unwrapped: 102.5.0esr -> 102.6.0esr
Date: Wed, 14 Dec 2022 00:47:29 +0000
Message-ID: <205798.c1350187690@nixpkgs.nixlore.dev>
In-Reply-To: <205798@nixpkgs.nixlore.dev>
References: <205798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205798#issuecomment-1350187690
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-205798-to-release-22.05 origin/release-22.05
cd .worktree/backport-205798-to-release-22.05
git checkout -b backport-205798-to-release-22.05
ancref=$(git merge-base 9159658fae569ba7e6d9b09c373a2866bb4bb0d6 7673d5110f3f12c2fb058b8e8a08a29179704de3)
git cherry-pick -x $ancref..7673d5110f3f12c2fb058b8e8a08a29179704de3
```

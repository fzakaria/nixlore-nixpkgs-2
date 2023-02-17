From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodejs: 14.21.2 -> 14.21.3, 16.19.0 -> 16.19.1, 18.14.0 -> 18.14.1, 19.6.0 -> 19.6.1
Date: Fri, 17 Feb 2023 13:06:22 +0000
Message-ID: <216771.c1434626841@nixpkgs.nixlore.dev>
In-Reply-To: <216771@nixpkgs.nixlore.dev>
References: <216771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216771#issuecomment-1434626841
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-216771-to-release-22.11 origin/release-22.11
cd .worktree/backport-216771-to-release-22.11
git checkout -b backport-216771-to-release-22.11
ancref=$(git merge-base 16415ac875d2abee1f11b1f263d4407abf2bc75b d42631d6c59fabbb3b4a6109cce8f22e75761b2f)
git cherry-pick -x $ancref..d42631d6c59fabbb3b4a6109cce8f22e75761b2f
```

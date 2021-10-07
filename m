From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 10.5.6 -> 10.5.8
Date: Thu, 07 Oct 2021 21:27:45 +0000
Message-ID: <140885.c938168426@nixpkgs.nixlore.dev>
In-Reply-To: <140885@nixpkgs.nixlore.dev>
References: <140885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140885#issuecomment-938168426
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-140885-to-release-21.05 origin/release-21.05
cd .worktree/backport-140885-to-release-21.05
git checkout -b backport-140885-to-release-21.05
ancref=$(git merge-base ba24275f11eeb9b7f1145c554e791f8d6ff2c262 1a534754569d1f7c6f1e2a74f61ada46556d2d4b)
git cherry-pick -x $ancref..1a534754569d1f7c6f1e2a74f61ada46556d2d4b
```

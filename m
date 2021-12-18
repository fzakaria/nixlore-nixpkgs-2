From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.buildImage: Fix incorrect layer unpack order before executing runAsRoot script
Date: Sat, 18 Dec 2021 10:08:11 +0000
Message-ID: <151150.c997180161@nixpkgs.nixlore.dev>
In-Reply-To: <151150@nixpkgs.nixlore.dev>
References: <151150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151150#issuecomment-997180161
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-151150-to-release-21.05 origin/release-21.05
cd .worktree/backport-151150-to-release-21.05
git checkout -b backport-151150-to-release-21.05
ancref=$(git merge-base f020f2bf2f0c03093e9644cf7b5cbdc8e6377967 57718902e34486288f63760faddda49ce2eecbdb)
git cherry-pick -x $ancref..57718902e34486288f63760faddda49ce2eecbdb
```

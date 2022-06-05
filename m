From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry2nix: 1.29.1 -> 1.30.0
Date: Sun, 05 Jun 2022 00:27:20 +0000
Message-ID: <176313.c1146711547@nixpkgs.nixlore.dev>
In-Reply-To: <176313@nixpkgs.nixlore.dev>
References: <176313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176313#issuecomment-1146711547
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-176313-to-release-21.11 origin/release-21.11
cd .worktree/backport-176313-to-release-21.11
git checkout -b backport-176313-to-release-21.11
ancref=$(git merge-base daeda0283b4cc463054886669d0f32aec0b1f83a 213d9cfba152fd702170f91c0fc0f00e437ca51e)
git cherry-pick -x $ancref..213d9cfba152fd702170f91c0fc0f00e437ca51e
```

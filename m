From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison: use finalAttrs pattern
Date: Tue, 13 Jun 2023 15:24:04 +0000
Message-ID: <237556.c1589536283@nixpkgs.nixlore.dev>
In-Reply-To: <237556@nixpkgs.nixlore.dev>
References: <237556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237556#issuecomment-1589536283
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-237556-to-release-23.05 origin/release-23.05
cd .worktree/backport-237556-to-release-23.05
git checkout -b backport-237556-to-release-23.05
ancref=$(git merge-base 9bb343d628baf5b1a29b3d58ba64d7b5fe2916d9 81fc11e2edc320cfac0d4d2a6cd1cb3a547857ec)
git cherry-pick -x $ancref..81fc11e2edc320cfac0d4d2a6cd1cb3a547857ec
```

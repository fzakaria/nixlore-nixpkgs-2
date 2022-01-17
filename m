From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-whatsapp: 0.2.2 -> 0.2.3
Date: Mon, 17 Jan 2022 18:05:34 +0000
Message-ID: <155303.c1014786184@nixpkgs.nixlore.dev>
In-Reply-To: <155303@nixpkgs.nixlore.dev>
References: <155303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155303#issuecomment-1014786184
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-155303-to-release-21.11 origin/release-21.11
cd .worktree/backport-155303-to-release-21.11
git checkout -b backport-155303-to-release-21.11
ancref=$(git merge-base 4fa7c297f2b0cc61fc0ff927a70cce7c294795ff 607053245155f6a337707887996ca0b39321e21f)
git cherry-pick -x $ancref..607053245155f6a337707887996ca0b39321e21f
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Wed, 05 Jan 2022 22:32:14 +0000
Message-ID: <153426.c1006130317@nixpkgs.nixlore.dev>
In-Reply-To: <153426@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#issuecomment-1006130317
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-153426-to-release-21.11 origin/release-21.11
cd .worktree/backport-153426-to-release-21.11
git checkout -b backport-153426-to-release-21.11
ancref=$(git merge-base 57e660a35eccd602e8d1811df7b8eb0701b8585d 7678a5848c057ec8298c84902b5de7213a56fdea)
git cherry-pick -x $ancref..7678a5848c057ec8298c84902b5de7213a56fdea
```

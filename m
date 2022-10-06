From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.streetsidesoftware.code-spell-ch: 2.3.1 -> 2.10.1
Date: Thu, 06 Oct 2022 08:15:18 +0000
Message-ID: <193938.c1269557595@nixpkgs.nixlore.dev>
In-Reply-To: <193938@nixpkgs.nixlore.dev>
References: <193938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193938#issuecomment-1269557595
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-193938-to-release-22.05 origin/release-22.05
cd .worktree/backport-193938-to-release-22.05
git checkout -b backport-193938-to-release-22.05
ancref=$(git merge-base 0490b307e5556a8804e710d0c744d29c80fbce48 3241ef22f987ed3dfee7456d0432842ba710736a)
git cherry-pick -x $ancref..3241ef22f987ed3dfee7456d0432842ba710736a
```

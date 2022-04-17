From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-whatsapp: 0.3.0 -> 0.3.1
Date: Sun, 17 Apr 2022 16:01:01 +0000
Message-ID: <169043.c1100906421@nixpkgs.nixlore.dev>
In-Reply-To: <169043@nixpkgs.nixlore.dev>
References: <169043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169043#issuecomment-1100906421
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-169043-to-release-21.11 origin/release-21.11
cd .worktree/backport-169043-to-release-21.11
git checkout -b backport-169043-to-release-21.11
ancref=$(git merge-base bd4dffcdb7c577d74745bd1eff6230172bd176d5 aaa165b6e5a356790896c86ac745e85ad9b1d56f)
git cherry-pick -x $ancref..aaa165b6e5a356790896c86ac745e85ad9b1d56f
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-mirror: 0.8.1 -> 0.9.2
Date: Wed, 30 Mar 2022 20:27:20 +0000
Message-ID: <166458.c1083592281@nixpkgs.nixlore.dev>
In-Reply-To: <166458@nixpkgs.nixlore.dev>
References: <166458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166458#issuecomment-1083592281
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-166458-to-release-21.11 origin/release-21.11
cd .worktree/backport-166458-to-release-21.11
git checkout -b backport-166458-to-release-21.11
ancref=$(git merge-base 32e61481c0bfd35d15282ae92c2ad220b1f46866 6aa45d8b5943eb03269a67d1a7646d8010fb7996)
git cherry-pick -x $ancref..6aa45d8b5943eb03269a67d1a7646d8010fb7996
```

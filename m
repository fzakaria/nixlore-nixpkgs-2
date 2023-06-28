From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopware-cli: 0.2.0 -> 0.2.1
Date: Wed, 28 Jun 2023 12:09:45 +0000
Message-ID: <240326.c1611287232@nixpkgs.nixlore.dev>
In-Reply-To: <240326@nixpkgs.nixlore.dev>
References: <240326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240326#issuecomment-1611287232
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-240326-to-release-23.05 origin/release-23.05
cd .worktree/backport-240326-to-release-23.05
git checkout -b backport-240326-to-release-23.05
ancref=$(git merge-base 1fe1484b87b60b88432c61b011c396ba73d41ff7 51d2e96156b99015a1a089d05b1e749b57646798)
git cherry-pick -x $ancref..51d2e96156b99015a1a089d05b1e749b57646798
```

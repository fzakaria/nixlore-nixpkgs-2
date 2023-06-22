From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-canary: 0.0.158 -> 0.0.160
Date: Thu, 22 Jun 2023 09:13:42 +0000
Message-ID: <238691.c1602293231@nixpkgs.nixlore.dev>
In-Reply-To: <238691@nixpkgs.nixlore.dev>
References: <238691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238691#issuecomment-1602293231
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-238691-to-release-23.05 origin/release-23.05
cd .worktree/backport-238691-to-release-23.05
git checkout -b backport-238691-to-release-23.05
ancref=$(git merge-base 1e08d91dfa9facdade906a99f52b4bcf9ac84c92 b29b09406eff0c941a907749b17c6267ef25aadf)
git cherry-pick -x $ancref..b29b09406eff0c941a907749b17c6267ef25aadf
```

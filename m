From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.2.5 -> 1.2.8
Date: Tue, 20 Jun 2023 00:44:00 +0000
Message-ID: <238455.c1597915488@nixpkgs.nixlore.dev>
In-Reply-To: <238455@nixpkgs.nixlore.dev>
References: <238455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238455#issuecomment-1597915488
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-238455-to-release-23.05 origin/release-23.05
cd .worktree/backport-238455-to-release-23.05
git checkout -b backport-238455-to-release-23.05
ancref=$(git merge-base e4303c56946283924adedd39994aa4a6d0e55d67 a9c9b6280d48ff1144ced9047c6400d2cfa991a6)
git cherry-pick -x $ancref..a9c9b6280d48ff1144ced9047c6400d2cfa991a6
```

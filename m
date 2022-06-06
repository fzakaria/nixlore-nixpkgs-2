From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Vimplugin update to fix coc
Date: Mon, 06 Jun 2022 15:19:17 +0000
Message-ID: <175324.c1147566795@nixpkgs.nixlore.dev>
In-Reply-To: <175324@nixpkgs.nixlore.dev>
References: <175324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175324#issuecomment-1147566795
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-175324-to-release-22.05 origin/release-22.05
cd .worktree/backport-175324-to-release-22.05
git checkout -b backport-175324-to-release-22.05
ancref=$(git merge-base 260ed44242cfba14b9fa53fb93d2aa7d1538388d c3337a717ed1b237481ed86fb2fc996e489750a7)
git cherry-pick -x $ancref..c3337a717ed1b237481ed86fb2fc996e489750a7
```

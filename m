From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux/6.0: init
Date: Wed, 05 Oct 2022 18:01:26 +0000
Message-ID: <194192.c1268761056@nixpkgs.nixlore.dev>
In-Reply-To: <194192@nixpkgs.nixlore.dev>
References: <194192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194192#issuecomment-1268761056
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-194192-to-release-22.05 origin/release-22.05
cd .worktree/backport-194192-to-release-22.05
git checkout -b backport-194192-to-release-22.05
ancref=$(git merge-base fd54651f5ffb4a36e8463e0c327a78442b26cbe7 09391bc41ac0e9a154c487dfb53eadc980d10e11)
git cherry-pick -x $ancref..09391bc41ac0e9a154c487dfb53eadc980d10e11
```

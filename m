From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromium,ungoogled-chromium,chromedriver: 116.0.5845.187/96 -> 117.0.5938.88
Date: Sun, 17 Sep 2023 14:05:39 +0000
Message-ID: <255653.c1722485431@nixpkgs.nixlore.dev>
In-Reply-To: <255653@nixpkgs.nixlore.dev>
References: <255653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255653#issuecomment-1722485431
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255653-to-release-23.05 origin/release-23.05
cd .worktree/backport-255653-to-release-23.05
git checkout -b backport-255653-to-release-23.05
ancref=$(git merge-base 5148520bfab61f99fd25fb9ff7bfbb50dad3c9db df39696f6b35b4e21cf15bb65518ee1b5f67ee3d)
git cherry-pick -x $ancref..df39696f6b35b4e21cf15bb65518ee1b5f67ee3d
```

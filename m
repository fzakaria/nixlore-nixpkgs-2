From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_13: 2.13.2 -> 2.13.3, nixVersions.nix_2_12: 2.12.0 -> 2.12.1
Date: Mon, 27 Feb 2023 18:41:12 +0000
Message-ID: <218649.c1446862155@nixpkgs.nixlore.dev>
In-Reply-To: <218649@nixpkgs.nixlore.dev>
References: <218649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218649#issuecomment-1446862155
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-218649-to-release-22.11 origin/release-22.11
cd .worktree/backport-218649-to-release-22.11
git checkout -b backport-218649-to-release-22.11
ancref=$(git merge-base f8b026c478c5c2fdd558fc04ea307082ddc30e94 b6290ed97015d2c35060a4369f316c1f0b66654d)
git cherry-pick -x $ancref..b6290ed97015d2c35060a4369f316c1f0b66654d
```

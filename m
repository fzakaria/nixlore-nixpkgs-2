From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.14.6 -> 1.14.8
Date: Thu, 22 Jun 2023 04:23:47 +0000
Message-ID: <236937.c1601991790@nixpkgs.nixlore.dev>
In-Reply-To: <236937@nixpkgs.nixlore.dev>
References: <236937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236937#issuecomment-1601991790
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.11
git worktree add -d .worktree/backport-236937-to-staging-22.11 origin/staging-22.11
cd .worktree/backport-236937-to-staging-22.11
git checkout -b backport-236937-to-staging-22.11
ancref=$(git merge-base 622850f61f78093fa568b00d30aaa6773b306638 b283645a1d74eabea4cd9efea0483735770bbf4b)
git cherry-pick -x $ancref..b283645a1d74eabea4cd9efea0483735770bbf4b
```

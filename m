From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.6.0 -> 4.6.1
Date: Sun, 27 Mar 2022 18:37:50 +0000
Message-ID: <165888.c1079991141@nixpkgs.nixlore.dev>
In-Reply-To: <165888@nixpkgs.nixlore.dev>
References: <165888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165888#issuecomment-1079991141
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-165888-to-release-21.11 origin/release-21.11
cd .worktree/backport-165888-to-release-21.11
git checkout -b backport-165888-to-release-21.11
ancref=$(git merge-base a9414de1228089d5e95eb478b1bb7d150e65600b e501354c13f89ac0671883ade1459b3353c39121)
git cherry-pick -x $ancref..e501354c13f89ac0671883ade1459b3353c39121
```

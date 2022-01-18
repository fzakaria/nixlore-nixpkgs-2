From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.33.106 -> 1.34.80
Date: Tue, 18 Jan 2022 11:55:43 +0000
Message-ID: <153912.c1015340183@nixpkgs.nixlore.dev>
In-Reply-To: <153912@nixpkgs.nixlore.dev>
References: <153912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153912#issuecomment-1015340183
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-153912-to-release-21.11 origin/release-21.11
cd .worktree/backport-153912-to-release-21.11
git checkout -b backport-153912-to-release-21.11
ancref=$(git merge-base 0b9e3edac812a899b01d22c4160d76ad1037edf9 b1a677f080e1308ff4104698652f9b5908604461)
git cherry-pick -x $ancref..b1a677f080e1308ff4104698652f9b5908604461
```

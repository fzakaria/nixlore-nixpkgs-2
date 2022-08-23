From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefox{,-bin}-unwrapped: 103.0.2 -> 104.0; firefox-esr-102-unwrapped: 102.1.0esr -> 102.2.0esr; firefox-91-esr-unwrapped: 91.12.0esr -> 91.13.0esr; firefox-beta-bin-unwrapped: 104.0b7 -> 104.b09; firefox-devedition-bin-unwrapped: 104.0b7 -> 104.b10
Date: Tue, 23 Aug 2022 16:13:32 +0000
Message-ID: <187906.c1224292769@nixpkgs.nixlore.dev>
In-Reply-To: <187906@nixpkgs.nixlore.dev>
References: <187906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187906#issuecomment-1224292769
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-187906-to-release-22.05 origin/release-22.05
cd .worktree/backport-187906-to-release-22.05
git checkout -b backport-187906-to-release-22.05
ancref=$(git merge-base b5d72febf1592c44a2540501fa9c0a5987b700a9 02cb054cf4a2c7573331c146dee8230b041e2aa5)
git cherry-pick -x $ancref..02cb054cf4a2c7573331c146dee8230b041e2aa5
```

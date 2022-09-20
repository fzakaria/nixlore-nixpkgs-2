From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-unwrapped: 104.0.2 -> 105.0; firefox-esr-102-unwrapped: 102.2.0esr -> 102.3.0esr
Date: Tue, 20 Sep 2022 14:43:48 +0000
Message-ID: <191990.c1252461766@nixpkgs.nixlore.dev>
In-Reply-To: <191990@nixpkgs.nixlore.dev>
References: <191990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191990#issuecomment-1252461766
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-191990-to-release-22.05 origin/release-22.05
cd .worktree/backport-191990-to-release-22.05
git checkout -b backport-191990-to-release-22.05
ancref=$(git merge-base 98392188f5500903d3f5234856a5df7a0e067c52 f559d89cd03c7fa9cea1b534e97a20d1f9b1fb13)
git cherry-pick -x $ancref..f559d89cd03c7fa9cea1b534e97a20d1f9b1fb13
```

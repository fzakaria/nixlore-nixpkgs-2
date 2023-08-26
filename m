From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.24.6 -> 0.25.0
Date: Sat, 26 Aug 2023 13:26:30 +0000
Message-ID: <251490.c1694341105@nixpkgs.nixlore.dev>
In-Reply-To: <251490@nixpkgs.nixlore.dev>
References: <251490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251490#issuecomment-1694341105
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-251490-to-release-23.05 origin/release-23.05
cd .worktree/backport-251490-to-release-23.05
git checkout -b backport-251490-to-release-23.05
ancref=$(git merge-base 770eccce4fac2d8029a5b6b274585ad5db7c65b8 dbf0e1dd95ca49918f416cb01d4a8d46793c306a)
git cherry-pick -x $ancref..dbf0e1dd95ca49918f416cb01d4a8d46793c306a
```

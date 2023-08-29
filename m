From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mariadb: 11.0.3, 10.11.5, 10.10.6, 10.9.8, 10.6.15, 10.5.22 & 10.4.31
Date: Tue, 29 Aug 2023 09:23:15 +0000
Message-ID: <249319.c1697078234@nixpkgs.nixlore.dev>
In-Reply-To: <249319@nixpkgs.nixlore.dev>
References: <249319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249319#issuecomment-1697078234
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-249319-to-release-23.05 origin/release-23.05
cd .worktree/backport-249319-to-release-23.05
git checkout -b backport-249319-to-release-23.05
ancref=$(git merge-base d8e769e78d2c411fcc064990172726725a6044ae 15054fe7a3efa76e2ab01f99b80c9a5781044b63)
git cherry-pick -x $ancref..15054fe7a3efa76e2ab01f99b80c9a5781044b63
```

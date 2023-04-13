From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glusterfs: 10.3 -> 11
Date: Thu, 13 Apr 2023 08:37:33 +0000
Message-ID: <225803.c1506572555@nixpkgs.nixlore.dev>
In-Reply-To: <225803@nixpkgs.nixlore.dev>
References: <225803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225803#issuecomment-1506572555
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-225803-to-release-22.11 origin/release-22.11
cd .worktree/backport-225803-to-release-22.11
git checkout -b backport-225803-to-release-22.11
ancref=$(git merge-base 2a66e714cf82caaf4cbc81f33e14491220f46a21 d3ddefde9baf4c7d34b7d3ba2ee918b9c8b0691f)
git cherry-pick -x $ancref..d3ddefde9baf4c7d34b7d3ba2ee918b9c8b0691f
```

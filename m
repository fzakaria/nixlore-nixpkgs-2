From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad: add support for exporting PDFs
Date: Sun, 25 Sep 2022 17:56:58 +0000
Message-ID: <192916.c1257245259@nixpkgs.nixlore.dev>
In-Reply-To: <192916@nixpkgs.nixlore.dev>
References: <192916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192916#issuecomment-1257245259
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-192916-to-release-22.05 origin/release-22.05
cd .worktree/backport-192916-to-release-22.05
git checkout -b backport-192916-to-release-22.05
ancref=$(git merge-base 2ff1d7bf8a92b6468d3647684aa03945fbbe3b08 855db46b9db5012e6f4056037d7630da1f6cc8f2)
git cherry-pick -x $ancref..855db46b9db5012e6f4056037d7630da1f6cc8f2
```

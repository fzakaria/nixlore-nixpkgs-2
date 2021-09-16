From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.35 -> 0.3.36
Date: Thu, 16 Sep 2021 19:24:58 +0000
Message-ID: <138160.c921183358@nixpkgs.nixlore.dev>
In-Reply-To: <138160@nixpkgs.nixlore.dev>
References: <138160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138160#issuecomment-921183358
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-138160-to-release-21.05 origin/release-21.05
cd .worktree/backport-138160-to-release-21.05
git checkout -b backport-138160-to-release-21.05
ancref=$(git merge-base 413d1cd38b798f8397dba24c2b1dcbd0f39321e4 996b51ee8569d7042ba1d92d87a51e9bf90e73b5)
git cherry-pick -x $ancref..996b51ee8569d7042ba1d92d87a51e9bf90e73b5
```

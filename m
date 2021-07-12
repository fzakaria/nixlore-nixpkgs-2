From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: 89.0.2 -> 90.0
Date: Mon, 12 Jul 2021 18:29:12 +0000
Message-ID: <130019.c878499082@nixpkgs.nixlore.dev>
In-Reply-To: <130019@nixpkgs.nixlore.dev>
References: <130019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130019#issuecomment-878499082
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-130019-to-release-21.05 origin/release-21.05
cd .worktree/backport-130019-to-release-21.05
git checkout -b backport-130019-to-release-21.05
ancref=$(git merge-base eb93bf6eed08d06bc4eb08b534e544b1f9b4e966 c6e51d03695efa90a8d09b41fe6441953e21d52a)
git cherry-pick -x $ancref..c6e51d03695efa90a8d09b41fe6441953e21d52a
```

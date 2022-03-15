From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_1_1; 1.1.1m -> 1.1.1.n; openssl_3_0: 3.0.1 -> 3.0.2
Date: Tue, 15 Mar 2022 21:35:22 +0000
Message-ID: <164281.c1068495289@nixpkgs.nixlore.dev>
In-Reply-To: <164281@nixpkgs.nixlore.dev>
References: <164281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164281#issuecomment-1068495289
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-164281-to-release-21.11 origin/release-21.11
cd .worktree/backport-164281-to-release-21.11
git checkout -b backport-164281-to-release-21.11
ancref=$(git merge-base db0fa0744cf57f566dd325540f4367fb3c81bb9f 72bb369245a84beaa5596f8ed551be470a20d6b2)
git cherry-pick -x $ancref..72bb369245a84beaa5596f8ed551be470a20d6b2
```

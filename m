From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juicefs: 1.0.3 -> 1.0.4
Date: Wed, 12 Apr 2023 21:34:53 +0000
Message-ID: <225435.c1505979853@nixpkgs.nixlore.dev>
In-Reply-To: <225435@nixpkgs.nixlore.dev>
References: <225435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225435#issuecomment-1505979853
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-225435-to-release-22.11 origin/release-22.11
cd .worktree/backport-225435-to-release-22.11
git checkout -b backport-225435-to-release-22.11
ancref=$(git merge-base 3c384353a64ee069240af601aa6781bb556351cf a28b56d4ca8676f35eba8b866ca321014536514a)
git cherry-pick -x $ancref..a28b56d4ca8676f35eba8b866ca321014536514a
```

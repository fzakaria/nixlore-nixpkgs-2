From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnix-lsp: 0.1.0 -> 0.2.1
Date: Thu, 23 Sep 2021 21:31:56 +0000
Message-ID: <139154.c926177972@nixpkgs.nixlore.dev>
In-Reply-To: <139154@nixpkgs.nixlore.dev>
References: <139154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139154#issuecomment-926177972
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-139154-to-release-21.05 origin/release-21.05
cd .worktree/backport-139154-to-release-21.05
git checkout -b backport-139154-to-release-21.05
ancref=$(git merge-base 6764a57d3290fbc9469b12fc890b0c43191ee5b0 3bcfecc268071364a6a781ef1b2ad6a6655c7d57)
git cherry-pick -x $ancref..3bcfecc268071364a6a781ef1b2ad6a6655c7d57
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.9.13 -> 2.9.14
Date: Wed, 04 May 2022 06:40:27 +0000
Message-ID: <171461.c1116976784@nixpkgs.nixlore.dev>
In-Reply-To: <171461@nixpkgs.nixlore.dev>
References: <171461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171461#issuecomment-1116976784
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-171461-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-171461-to-staging-21.11
git checkout -b backport-171461-to-staging-21.11
ancref=$(git merge-base 51a899bdc1e8b28ed6783f9d382d3b9e7838e4b2 207c4030f52ccefe6908b4589b837300bd6debfe)
git cherry-pick -x $ancref..207c4030f52ccefe6908b4589b837300bd6debfe
```

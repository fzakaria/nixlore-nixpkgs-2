From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.2-37 -> 7.1.2-38
Date: Mon, 14 Dec 2026 00:38:22 +0000
Message-ID: <602023.c7683754181@nixpkgs.nixlore.dev>
In-Reply-To: <602023@nixpkgs.nixlore.dev>
References: <602023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602023#issuecomment-7683754181
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-602023-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-602023-to-staging-26.11
git switch --create backport-602023-to-staging-26.11
git cherry-pick -x 13e0ef2a91059b9b270451676eaee44d5512cdeb
```

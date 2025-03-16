From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sun, 16 Mar 2025 02:58:03 +0000
Message-ID: <234651.c2727152831@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2727152831
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-234651-to-release-24.11 origin/release-24.11
cd .worktree/backport-234651-to-release-24.11
git switch --create backport-234651-to-release-24.11
git cherry-pick -x 2439ead79150130e48f6c45409337125f4250685 bbdf8601bcf2a7e733d5ef2552109a5d8d5a44ce
```

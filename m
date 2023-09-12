From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prefetch-npm-deps: add support for NIX_NPM_TOKENS env var
Date: Tue, 12 Sep 2023 16:41:43 +0000
Message-ID: <251066.c1716083236@nixpkgs.nixlore.dev>
In-Reply-To: <251066@nixpkgs.nixlore.dev>
References: <251066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251066#issuecomment-1716083236
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-251066-to-release-23.05 origin/release-23.05
cd .worktree/backport-251066-to-release-23.05
git checkout -b backport-251066-to-release-23.05
ancref=$(git merge-base 6070365bac7f68437f4ec872662078fc8288d51d 7f76ac6e098c7d0b8793b829cf122da5901e130c)
git cherry-pick -x $ancref..7f76ac6e098c7d0b8793b829cf122da5901e130c
```

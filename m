From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudlog: 2.4.8 -> 2.4.9
Date: Sun, 17 Sep 2023 18:17:22 +0000
Message-ID: <255538.c1722534805@nixpkgs.nixlore.dev>
In-Reply-To: <255538@nixpkgs.nixlore.dev>
References: <255538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255538#issuecomment-1722534805
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255538-to-release-23.05 origin/release-23.05
cd .worktree/backport-255538-to-release-23.05
git checkout -b backport-255538-to-release-23.05
ancref=$(git merge-base 23edd7b66d7bec23fb30404d9d106e7f54d74ea5 04114d34a6b58b792400ec33eb282a5ebb5dcd27)
git cherry-pick -x $ancref..04114d34a6b58b792400ec33eb282a5ebb5dcd27
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_1_1: fix build on Darwin
Date: Thu, 20 Jan 2022 17:23:14 +0000
Message-ID: <155079.c1017740802@nixpkgs.nixlore.dev>
In-Reply-To: <155079@nixpkgs.nixlore.dev>
References: <155079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155079#issuecomment-1017740802
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-155079-to-release-21.11 origin/release-21.11
cd .worktree/backport-155079-to-release-21.11
git checkout -b backport-155079-to-release-21.11
ancref=$(git merge-base 2b053bc2c17dff67a41e60f59c5e1a11fef4edca 6475634e96af4c3ab578d90b7942c15aeffa0e62)
git cherry-pick -x $ancref..6475634e96af4c3ab578d90b7942c15aeffa0e62
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2 and python3: build unoptimized bytecode again
Date: Fri, 30 Jul 2021 07:31:44 +0000
Message-ID: <120858.c889693149@nixpkgs.nixlore.dev>
In-Reply-To: <120858@nixpkgs.nixlore.dev>
References: <120858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120858#issuecomment-889693149
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-120858-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-120858-to-staging-21.05
git checkout -b backport-120858-to-staging-21.05
ancref=$(git merge-base 57ef4455c14dbbe007c19bc7a8fb9db8f7243e76 054d7d75a4d78dd54978d9d7cd5a2a9b649f493c)
git cherry-pick -x $ancref..054d7d75a4d78dd54978d9d7cd5a2a9b649f493c
```

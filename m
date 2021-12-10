From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-{cli,gui}: 0.17.2.3 -> 0.17.3.0
Date: Fri, 10 Dec 2021 12:21:36 +0000
Message-ID: <149939.c990928081@nixpkgs.nixlore.dev>
In-Reply-To: <149939@nixpkgs.nixlore.dev>
References: <149939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149939#issuecomment-990928081
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-149939-to-release-21.11 origin/release-21.11
cd .worktree/backport-149939-to-release-21.11
git checkout -b backport-149939-to-release-21.11
ancref=$(git merge-base 296081d9fa5a0606de52c72c3a9f2eb19f42a6ca ebf7c3606cb1e2225a6f833d196d056e60a0f76a)
git cherry-pick -x $ancref..ebf7c3606cb1e2225a6f833d196d056e60a0f76a
```

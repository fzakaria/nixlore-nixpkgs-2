From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goreleaser: 1.16.0 -> 1.16.1
Date: Tue, 21 Mar 2023 16:51:01 +0000
Message-ID: <221100.c1478242135@nixpkgs.nixlore.dev>
In-Reply-To: <221100@nixpkgs.nixlore.dev>
References: <221100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221100#issuecomment-1478242135
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-221100-to-release-22.11 origin/release-22.11
cd .worktree/backport-221100-to-release-22.11
git checkout -b backport-221100-to-release-22.11
ancref=$(git merge-base c373fc96267c1a09e84fbc0c3b1bfbf4f798ac7a 57bb04e38e2ffa1972d7d430667dd6d8ed323237)
git cherry-pick -x $ancref..57bb04e38e2ffa1972d7d430667dd6d8ed323237
```

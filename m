From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlassian-confluence: 7.17.1 -> 7.18.1
Date: Sat, 04 Jun 2022 12:16:11 +0000
Message-ID: <176220.c1146598331@nixpkgs.nixlore.dev>
In-Reply-To: <176220@nixpkgs.nixlore.dev>
References: <176220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176220#issuecomment-1146598331
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-176220-to-release-22.05 origin/release-22.05
cd .worktree/backport-176220-to-release-22.05
git checkout -b backport-176220-to-release-22.05
ancref=$(git merge-base 619d7f6ce3632ce5e82eb3268096f8d63e160344 4f250bc45a2d275cfb78cca484adc9ffbed349e3)
git cherry-pick -x $ancref..4f250bc45a2d275cfb78cca484adc9ffbed349e3
```

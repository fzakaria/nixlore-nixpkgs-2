From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: add passthru.updateScript
Date: Sat, 22 Apr 2023 23:26:20 +0000
Message-ID: <222631.c1518895432@nixpkgs.nixlore.dev>
In-Reply-To: <222631@nixpkgs.nixlore.dev>
References: <222631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222631#issuecomment-1518895432
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-222631-to-release-22.11 origin/release-22.11
cd .worktree/backport-222631-to-release-22.11
git checkout -b backport-222631-to-release-22.11
ancref=$(git merge-base 40e4b45adcbeccf7356bf0673a837dea4cd012ae f23f3bb3bfffd9edd7749feae9d5e70249b6d503)
git cherry-pick -x $ancref..f23f3bb3bfffd9edd7749feae9d5e70249b6d503
```

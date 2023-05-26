From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.davidanson.vscode-markdownlint: 0.49.0 -> 0.50.0
Date: Fri, 26 May 2023 09:21:49 +0000
Message-ID: <230818.c1564086882@nixpkgs.nixlore.dev>
In-Reply-To: <230818@nixpkgs.nixlore.dev>
References: <230818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230818#issuecomment-1564086882
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-230818-to-release-22.11 origin/release-22.11
cd .worktree/backport-230818-to-release-22.11
git checkout -b backport-230818-to-release-22.11
ancref=$(git merge-base b07b3998f169fd3e5b5f994621449c79b3739fcd 85003bfef9a988ff7a0c31298239e5f32eee2e46)
git cherry-pick -x $ancref..85003bfef9a988ff7a0c31298239e5f32eee2e46
```

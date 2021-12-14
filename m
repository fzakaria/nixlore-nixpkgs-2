From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mindustry: unbreak
Date: Tue, 14 Dec 2021 09:11:43 +0000
Message-ID: <146557.c993329223@nixpkgs.nixlore.dev>
In-Reply-To: <146557@nixpkgs.nixlore.dev>
References: <146557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146557#issuecomment-993329223
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-146557-to-release-21.11 origin/release-21.11
cd .worktree/backport-146557-to-release-21.11
git checkout -b backport-146557-to-release-21.11
ancref=$(git merge-base e4562b5e0ac5f32415e3ecc8017b31b5d5cf46db 9e58e392a463a5e0c6585e179746b20f138054f7)
git cherry-pick -x $ancref..9e58e392a463a5e0c6585e179746b20f138054f7
```

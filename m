From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hadoop: security updates
Date: Wed, 13 Jul 2022 06:44:43 +0000
Message-ID: <179461.c1182829966@nixpkgs.nixlore.dev>
In-Reply-To: <179461@nixpkgs.nixlore.dev>
References: <179461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179461#issuecomment-1182829966
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-179461-to-release-22.05 origin/release-22.05
cd .worktree/backport-179461-to-release-22.05
git checkout -b backport-179461-to-release-22.05
ancref=$(git merge-base e94f1b45efd69a6ad89b28dd4944a2bc6e825007 136574f2a3bb8800344cc7e14f21589cb858ecba)
git cherry-pick -x $ancref..136574f2a3bb8800344cc7e14f21589cb858ecba
```

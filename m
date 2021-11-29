From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routinator: 0.10.1 -> 0.10.2
Date: Mon, 29 Nov 2021 18:15:48 +0000
Message-ID: <145348.c981891001@nixpkgs.nixlore.dev>
In-Reply-To: <145348@nixpkgs.nixlore.dev>
References: <145348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145348#issuecomment-981891001
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-145348-to-release-21.05 origin/release-21.05
cd .worktree/backport-145348-to-release-21.05
git checkout -b backport-145348-to-release-21.05
ancref=$(git merge-base d8f5d7f06b677023cea3f7f1d6fd932a5669d089 a5f1139b5423c818b8fd5fe58c6cff43ae29a134)
git cherry-pick -x $ancref..a5f1139b5423c818b8fd5fe58c6cff43ae29a134
```

From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 8.1.23, 8.2.10
Date: Sun, 03 Sep 2023 10:20:48 +0000
Message-ID: <253069.c1704107859@nixpkgs.nixlore.dev>
In-Reply-To: <253069@nixpkgs.nixlore.dev>
References: <253069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253069#issuecomment-1704107859
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-253069-to-release-23.05 origin/release-23.05
cd .worktree/backport-253069-to-release-23.05
git checkout -b backport-253069-to-release-23.05
ancref=$(git merge-base 5e9ff98d1dccbb391a9769b5dc660a5f6e39c18b 913dbe6f3c7b48360d7af87f4b55e03b69495300)
git cherry-pick -x $ancref..913dbe6f3c7b48360d7af87f4b55e03b69495300
```

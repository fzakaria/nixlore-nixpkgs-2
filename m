From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentsdb: add patches for CVE-2023-25826, CVE-2023-25827 & more
Date: Mon, 22 May 2023 20:45:41 +0000
Message-ID: <231876.c1557965212@nixpkgs.nixlore.dev>
In-Reply-To: <231876@nixpkgs.nixlore.dev>
References: <231876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231876#issuecomment-1557965212
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-231876-to-release-22.11 origin/release-22.11
cd .worktree/backport-231876-to-release-22.11
git checkout -b backport-231876-to-release-22.11
ancref=$(git merge-base 0881ec47314950628579240af1873a73b4ccbe84 f6db29a5d3e5e2fc7dfa69663fc5f3c1688755f9)
git cherry-pick -x $ancref..f6db29a5d3e5e2fc7dfa69663fc5f3c1688755f9
```

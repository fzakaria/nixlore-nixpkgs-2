From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefox, firefox-bin: 100.0.2 -> 101.0; firefox-esr: 91.9.1esr -> 91.10.0esr; spidermonkey: 91.9.1 -> 91.10.0
Date: Tue, 31 May 2022 15:39:36 +0000
Message-ID: <175514.c1142299504@nixpkgs.nixlore.dev>
In-Reply-To: <175514@nixpkgs.nixlore.dev>
References: <175514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175514#issuecomment-1142299504
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-175514-to-release-21.11 origin/release-21.11
cd .worktree/backport-175514-to-release-21.11
git checkout -b backport-175514-to-release-21.11
ancref=$(git merge-base 5643714dea562f0161529ab23058562afeff46d0 ab1dd069c74d984992fa03cb94da97709a153518)
git cherry-pick -x $ancref..ab1dd069c74d984992fa03cb94da97709a153518
```

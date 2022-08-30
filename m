From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icewm: 2.9.8 -> 2.9.9
Date: Tue, 30 Aug 2022 05:43:33 +0000
Message-ID: <184854.c1231170205@nixpkgs.nixlore.dev>
In-Reply-To: <184854@nixpkgs.nixlore.dev>
References: <184854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184854#issuecomment-1231170205
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-184854-to-release-22.05 origin/release-22.05
cd .worktree/backport-184854-to-release-22.05
git checkout -b backport-184854-to-release-22.05
ancref=$(git merge-base 1d86e567527d433ef8b9e4829d61d3a0fcb19ec7 481d1cf853a6bcc45e0dde933420eb2ec133c0b6)
git cherry-pick -x $ancref..481d1cf853a6bcc45e0dde933420eb2ec133c0b6
```

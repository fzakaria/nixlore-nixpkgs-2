From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 91.0 -> 91.0.1 [High security fix]
Date: Thu, 19 Aug 2021 03:04:44 +0000
Message-ID: <134744.c901572790@nixpkgs.nixlore.dev>
In-Reply-To: <134744@nixpkgs.nixlore.dev>
References: <134744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134744#issuecomment-901572790
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-134744-to-release-21.05 origin/release-21.05
cd .worktree/backport-134744-to-release-21.05
git checkout -b backport-134744-to-release-21.05
ancref=$(git merge-base 5dd41287233d2d670645966dce7e1413af291e61 58b1998aa9d8e3705a2925bf2a53c355fffcda08)
git cherry-pick -x $ancref..58b1998aa9d8e3705a2925bf2a53c355fffcda08
```

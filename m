From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.iso8601: 1.0.2 -> 1.1.0
Date: Fri, 30 Sep 2022 10:05:26 +0000
Message-ID: <193676.c1263371776@nixpkgs.nixlore.dev>
In-Reply-To: <193676@nixpkgs.nixlore.dev>
References: <193676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193676#issuecomment-1263371776
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that this is no longer the way to not get all people notified while changing the branch...sorry.

```bash
git rebase --onto=$(git merge-base upstream/staging upstream/staging-next) HEAD~1
git push -f
```

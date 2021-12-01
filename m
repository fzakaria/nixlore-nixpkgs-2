From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-python: fix configure dependency on python3
Date: Wed, 01 Dec 2021 21:51:30 +0000
Message-ID: <148193.c984086097@nixpkgs.nixlore.dev>
In-Reply-To: <148193@nixpkgs.nixlore.dev>
References: <148193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148193#issuecomment-984086097
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needs to target staging 


```
# finding the common merge base will avoid pinging all CODEOWNERs
common=$(git merge-base origin/master origin/staging)
git rebase --onto=$common HEAD~1 # or however many commits you want to pull
git push --force
```
then change the base branch in the github PR from `master` -> `staging`

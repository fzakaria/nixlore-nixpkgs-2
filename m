From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: fix flag handling
Date: Fri, 03 Dec 2021 04:32:36 +0000
Message-ID: <148279.c985208037@nixpkgs.nixlore.dev>
In-Reply-To: <148279@nixpkgs.nixlore.dev>
References: <148279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148279#issuecomment-985208037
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

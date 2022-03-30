From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: rebase master to staging without pinging people
Date: Wed, 30 Mar 2022 21:27:47 +0000
Message-ID: <166472.r926743861@nixpkgs.nixlore.dev>
In-Reply-To: <166472@nixpkgs.nixlore.dev>
References: <166472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166472#pullrequestreview-926743861
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

i've been using this made by jonringer
```
# finding the common merge base will avoid pinging all CODEOWNERs
common=$(git merge-base origin/master origin/staging)
git rebase --onto=$common HEAD~1 # or however many commits you want to pull
git push --force
```
now i wont have to dig up my notes everytime hehe

Reviewed-by: Artturin <Artturin@users.noreply.github.com>

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/{text/typesetting}: replace name with pname&version
Date: Mon, 02 Aug 2021 15:23:51 +0000
Message-ID: <131709.c891115922@nixpkgs.nixlore.dev>
In-Reply-To: <131709@nixpkgs.nixlore.dev>
References: <131709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131709#issuecomment-891115922
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for rebasing, you can do:
```
common=$(git merge-base origin/master origin/staging)
git rebase --onto=$common HEAD~4 # or however many commits you want to carry over
git push ... ... --force
```
then change the base branch to the relevant branch.

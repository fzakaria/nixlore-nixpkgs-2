From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Tor 21.05
Date: Thu, 28 Oct 2021 21:17:52 +0000
Message-ID: <143425.c954224861@nixpkgs.nixlore.dev>
In-Reply-To: <143425@nixpkgs.nixlore.dev>
References: <143425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143425#issuecomment-954224861
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Congrats, you probably just pinged the all recently active Nix developers :D

I'm pretty sure @prusnak is aware of this; please limit commentary to constructive comments.

For future reference, one way of rebasing a PR without spamming would be:

```
# finding the common merge base will avoid pinging all CODEOWNERs
common=$(git merge-base origin/master origin/staging)
git rebase --onto=$common HEAD~1 # or however many commits you want to pull
git push .. ... --force
```
then change the base branch in the github

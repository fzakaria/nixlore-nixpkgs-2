From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum-ltc: unbreak
Date: Sun, 23 Jan 2022 01:36:46 +0000
Message-ID: <156228.c1019391286@nixpkgs.nixlore.dev>
In-Reply-To: <156228@nixpkgs.nixlore.dev>
References: <156228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156228#issuecomment-1019391286
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python-unstable was just merged. do you mind rebasing this to staging?

```
# finding the common merge base will avoid pinging all CODEOWNERs
common=$(git merge-base HEAD origin/staging)
git rebase --onto=$common HEAD~1 # or however many commits you want to pull
git push .. ... --force
```
then change the base branch in the github PR from `python-unstable` -> `staging`

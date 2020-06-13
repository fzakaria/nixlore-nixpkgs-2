From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flake8: 3.7.9 -> 3.8.3
Date: Sat, 13 Jun 2020 21:33:42 +0000
Message-ID: <90256.c643681231@nixpkgs.nixlore.dev>
In-Reply-To: <90256@nixpkgs.nixlore.dev>
References: <90256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90256#issuecomment-643681231
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since this change causes over 500 rebuilds, do you mind targeting the staging branch

```
git rebase --onto=staging HEAD~1
git push .. ... --force
```
then change the base branch in the github PR from `master` -> `staging`

See https://nixos.org/nixpkgs/manual/#submitting-changes-staging-branch for more details on staging branch

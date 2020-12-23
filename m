From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: install shell completions
Date: Wed, 23 Dec 2020 02:49:52 +0000
Message-ID: <107434.c749895106@nixpkgs.nixlore.dev>
In-Reply-To: <107434@nixpkgs.nixlore.dev>
References: <107434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107434#issuecomment-749895106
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

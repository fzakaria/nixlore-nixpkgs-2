From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.gitlab: 2.9.0 -> 3.1.0
Date: Thu, 19 Nov 2020 21:37:48 +0000
Message-ID: <103632.c730652211@nixpkgs.nixlore.dev>
In-Reply-To: <103632@nixpkgs.nixlore.dev>
References: <103632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103632#issuecomment-730652211
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than backports, PR's should go to the `master` branch, not `nixos-unstable`. Assuming that the nixpkgs remote is called `upstream`, you can change the branch without any noise with
```
git rebase --onto $(git merge-base upstream/nixos-unstable upstream/master) HEAD~1
git push -f
```

And then changing the base branch in the GitHub UI (see the `Edit` button at the top of this PR)

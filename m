From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Build `pulumi` binary and packages from source
Date: Sun, 06 Nov 2022 13:45:05 +0000
Message-ID: <196945.c1304804929@nixpkgs.nixlore.dev>
In-Reply-To: <196945@nixpkgs.nixlore.dev>
References: <196945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196945#issuecomment-1304804929
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nice work, it passes nixpkgs-review: 
```
$ git worktree add /home/teto/.cache/nixpkgs-review/pr-196945/nixpkgs 2afef94930278404ab7e84535952966caed470d1
Preparing worktree (detached HEAD 2afef949302)
Updating files: 100% (32578/32578), done.
HEAD is now at 2afef949302 Merge pull request #198987 from SuperSandro2000/python310Packages.cairocffi
$ git merge --no-commit --no-ff 4653ebd52d59e62d0171a59511fe4d2f147b62f9
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/teto/.cache/nixpkgs-review/pr-196945/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/196945

12 packages built:
pulumi pulumiPackages.pulumi-aws-native pulumiPackages.pulumi-azure-native pulumiPackages.pulumi-language-python pulumiPackages.pulumi-random python310Packages.pulumi python310Packages.pulumi-aws python310Packages.pulumi-aws-native python310Packages.pulumi-azure-native python310Packages.pulumi-random python39Packages.pulumi python39Packages.pulumi-aws
```
Without any objection, I think we can merge in a couple days ?

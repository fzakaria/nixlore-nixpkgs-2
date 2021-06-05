From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: 0.16.2.1 -> 0.16.3
Date: Sat, 05 Jun 2021 19:16:16 +0000
Message-ID: <125824.c855283763@nixpkgs.nixlore.dev>
In-Reply-To: <125824@nixpkgs.nixlore.dev>
References: <125824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125824#issuecomment-855283763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm...
> 
> `nixpkgs-review pr 125824`
> ```shell
> $ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/125824/head:refs/nixpkgs-review/1
> remote: Enumerating objects: 21, done.
> remote: Counting objects: 100% (17/17), done.
> remote: Compressing objects: 100% (12/12), done.
> remote: Total 21 (delta 6), reused 6 (delta 4), pack-reused 4
> Unpacking objects: 100% (21/21), 220.62 KiB | 1.61 MiB/s, done.
> From https://github.com/NixOS/nixpkgs
>    157aee00a5b..e5a5056b646  master     -> refs/nixpkgs-review/0
> $ git worktree add /Users/yevhenshymotiuk/.cache/nixpkgs-review/pr-125824-1/nixpkgs e5a5056b6461f0696f8c2e53cf7229d12a0a6959
> Preparing worktree (detached HEAD e5a5056b646)
> Updating files: 100% (26377/26377), done.
> HEAD is now at e5a5056b646 gixy: works on darwin platform too (#125713)
> $ git merge --no-commit --no-ff 8476d40851da8e216a41379f0ad9d4d53ca77c8c
> Automatic merge went well; stopped before committing as requested
> $ nix --experimental-features nix-command build --no-link --keep-going -f /Users/yevhenshymotiuk/.cache/nixpkgs-review/pr-125824-1/build.nix
> waiting for locks or build slots...
> building '/nix/store/zl1rwmsjybva65a6j4bz42hifp66gywk-python3.9-pipx-0.16.3.drv'...
> building '/nix/store/s9fhnj1y2v8aslm8vm4rzwjjq0pirchi-review-shell.drv'...
> 
> Link to currently reviewing PR:
> https://github.com/NixOS/nixpkgs/pull/125824
> 
> 2 packages built:
> python38Packages.pipx python39Packages.pipx
> ```

Did you build with sandbox enabled?

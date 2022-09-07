From: "NelsonJeppesen" <NelsonJeppesen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glooctl: 1.12.11 -> 1.12.12
Date: Wed, 07 Sep 2022 22:18:35 +0000
Message-ID: <189735.r1099884042@nixpkgs.nixlore.dev>
In-Reply-To: <189735@nixpkgs.nixlore.dev>
References: <189735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189735#pullrequestreview-1099884042
X-GitHub-Login: NelsonJeppesen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:+1:  looks good

```
❯ nixpkgs-review pr 189735 --run 'glooctl check'
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/189735/head:refs/nixpkgs-review/1
$ git worktree add /home/nelson/.cache/nixpkgs-review/pr-189735-3/nixpkgs c27e7255b8907b54ff6ddb6423110e2ea0139414
Preparing worktree (detached HEAD c27e7255b89)
Updating files: 100% (31751/31751), done.
HEAD is now at c27e7255b89 Merge pull request #190180 from r-ryantm/auto-update/sumneko-lua-language-server
$ git merge --no-commit --no-ff 50ad4b18260af918433fb7aac97ed95c4c1c8d4c
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/nelson/.cache/nixpkgs-review/pr-189735-3/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/189735

1 package built:
glooctl

$ /nix/store/2fgi9kcgh7wabarghii6qxh9646y1r4y-nix-2.11.0/bin/nix-shell /home/nelson/.cache/nixpkgs-review/pr-189735-3/shell.nix --run glooctl check
----------
glooctl binary version (1.12.12) differs from server components (v1.11.6) by at least a minor version.
Consider running:
glooctl upgrade --release=v1.11.6
----------

Checking deployments... OK
Checking pods... OK
Checking upstreams... OK
Checking upstream groups...
...
```

Reviewed-by: NelsonJeppesen <NelsonJeppesen@users.noreply.github.com>

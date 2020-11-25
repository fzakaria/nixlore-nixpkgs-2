From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viber: 7.0.0.1035 -> 13.3.1.22
Date: Wed, 25 Nov 2020 09:52:12 +0000
Message-ID: <104880.c733597949@nixpkgs.nixlore.dev>
In-Reply-To: <104880@nixpkgs.nixlore.dev>
References: <104880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104880#issuecomment-733597949
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
❯ nixpkgs-review pr 104880
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs nixos-unstable:refs/nixpkgs-review/0 pull/104880/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
 * [new branch]              nixos-unstable        -> refs/nixpkgs-review/0
 * [new ref]                 refs/pull/104880/head -> refs/nixpkgs-review/1
$ git worktree add /home/sevenfourk/.cache/nixpkgs-review/pr-104880/nixpkgs 2247d824fe07f16325596acc7faa286502faffd1
Preparing worktree (detached HEAD 2247d824fe0)
Updating files: 100% (23269/23269), done.
HEAD is now at 2247d824fe0 Merge pull request #104479 from Mic92/freeoffice
$ nix-env -f /home/sevenfourk/.cache/nixpkgs-review/pr-104880/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 9173b3e67ee1ed0516456db43af797e7c3f8ce87
Updating 2247d824fe0..9173b3e67ee
Fast-forward
 pkgs/applications/networking/instant-messengers/viber/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
$ nix-env -f /home/sevenfourk/.cache/nixpkgs-review/pr-104880/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
viber

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/sevenfourk/.cache/nixpkgs-review/pr-104880/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
[2 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/104880
1 package built:
viber

[0.0 MiB DL]
$ nix-shell /home/sevenfourk/.cache/nixpkgs-review/pr-104880/shell.nix
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/fp7y3g7nwsy3hp0xlgmbh2rigz1ksjss-bash-interactive-4.4-p23-dev
copying path '/nix/store/fp7y3g7nwsy3hp0xlgmbh2rigz1ksjss-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...

[nix-shell:~/.cache/nixpkgs-review/pr-104880]$
```

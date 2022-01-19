From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.octo-nvim: init at 2022-01-13
Date: Wed, 19 Jan 2022 22:09:23 +0000
Message-ID: <155181.c1016918227@nixpkgs.nixlore.dev>
In-Reply-To: <155181@nixpkgs.nixlore.dev>
References: <155181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155181#issuecomment-1016918227
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto could you make a pr?

```
[artturin@nixos:~]$ review 150637 -p help2man
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs staging:refs/nixpkgs-review/0 pull/150637/head:refs/nixpkgs-review/1
$ git worktree add /home/artturin/.cache/nixpkgs-review/pr-150637-3/nixpkgs 13cac624b4277901b55585ef76fea29a9b66b41b
Preparing worktree (detached HEAD 13cac624b42)
Updating files: 100% (29355/29355), done.
HEAD is now at 13cac624b42 Merge staging-next into staging
$ git merge --no-commit --no-ff e68d2cf1284087f39b1ff55b62f656b0d111f352
Automatic merge went well; stopped before committing as requested
error: attribute 'vim-addon-vim2nix' missing

       at /home/artturin/.cache/nixpkgs-review/pr-150637-3/nixpkgs/pkgs/misc/vim-plugins/vim-utils.nix:168:11:

          167|         # back to a string.
          168|         ( knownPlugins.${plugin} // { pname = plugin; })
             |           ^
          169|       else
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --expr (import /nix/store/8hl196mx0rijshxb8408jcc87g45xkhx-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmptbocq1mc; }) failed to run, /tmp/tmptbocq1mc was stored inspection
https://github.com/NixOS/nixpkgs/pull/150637 failed to build
```

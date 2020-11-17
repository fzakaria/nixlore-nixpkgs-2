From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopls: 0.5.1 -> 0.5.3
Date: Tue, 17 Nov 2020 17:26:30 +0000
Message-ID: <104065.r532614205@nixpkgs.nixlore.dev>
In-Reply-To: <104065@nixpkgs.nixlore.dev>
References: <104065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104065#pullrequestreview-532614205
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

```
✔ ~/src/github.com/nixos/nixpkgs [master|✔] 
12:24 $ nixpkgs-review pr 104065
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/104065/head:refs/nixpkgs-review/1
remote: Enumerating objects: 7, done.
remote: Counting objects: 100% (7/7), done.
remote: Total 7 (delta 5), reused 7 (delta 5), pack-reused 0
Unpacking objects: 100% (7/7), 1004 bytes | 167.00 KiB/s, done.
From ssh://github.com/NixOS/nixpkgs
   ba20bc872f3..08e6c4d0017  master                -> refs/nixpkgs-review/0
 + e7f584a2728...62d6a76324c refs/pull/104065/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/matt/.cache/nixpkgs-review/pr-104065/nixpkgs 08e6c4d00175aa8f026aea12e03b601787d69658
Preparing worktree (detached HEAD 08e6c4d0017)
HEAD is now at 08e6c4d0017 Merge pull request #104018 from NeQuissimus/xterm_update
$ git merge --no-commit 62d6a76324c7e6bb88161fdc7dad2a617ba33743
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/matt/.cache/nixpkgs-review/pr-104065/build.nix
[6 built, 124 copied (1239.9 MiB), 263.7 MiB DL]
https://github.com/NixOS/nixpkgs/pull/104065
2 packages built:
gopls vimPlugins.vim-go

$ nix-shell /home/matt/.cache/nixpkgs-review/pr-104065/shell.nix
these paths will be fetched (0.51 MiB download, 2.47 MiB unpacked):
  /nix/store/7lcyaj255bpb02niabwziw958zyng9r4-bash-interactive-4.4-p23-dev
  /nix/store/b9njmjgz6clraszgq8rq4hkzymd8y1g7-bash-interactive-4.4-p23-doc
  /nix/store/hddxf1kvz6lxz573pa9zaz0nmxx85f3w-bash-interactive-4.4-p23-info
  /nix/store/nlmnrkphg45vwy69vnaaf4a4j21wa6fz-bash-interactive-4.4-p23-man
copying path '/nix/store/b9njmjgz6clraszgq8rq4hkzymd8y1g7-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/7lcyaj255bpb02niabwziw958zyng9r4-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hddxf1kvz6lxz573pa9zaz0nmxx85f3w-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/nlmnrkphg45vwy69vnaaf4a4j21wa6fz-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...

[nix-shell:~/.cache/nixpkgs-review/pr-104065]$ ./results/gopls/bin/gopls version
golang.org/x/tools/gopls v0.5.3
    golang.org/x/tools/gopls@(devel)
```

Reviewed-by: mdlayher <mdlayher@users.noreply.github.com>

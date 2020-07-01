From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.html-sanitizer init at 1.9.1
Date: Wed, 01 Jul 2020 17:57:56 +0000
Message-ID: <91962.c652564780@nixpkgs.nixlore.dev>
In-Reply-To: <91962@nixpkgs.nixlore.dev>
References: <91962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91962#issuecomment-652564780
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nixpkgs-review rev 6f1cbf1
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/cole/.cache/nixpkgs-review/rev-6f1cbf1c393983a7fe17375c964726cc97462d75-1/nixpkgs 08df77da32b8adb91f45cbf0dd978fb9d46feaa7
Preparing worktree (detached HEAD 08df77da32b)
Updating files: 100% (22016/22016), done.
HEAD is now at 08df77da32b python3Packages.qasm2image: mark broken
$ nix-env -f /home/cole/.cache/nixpkgs-review/rev-6f1cbf1c393983a7fe17375c964726cc97462d75-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 6f1cbf1c393983a7fe17375c964726cc97462d75
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/cole/.cache/nixpkgs-review/rev-6f1cbf1c393983a7fe17375c964726cc97462d75-1/nixpkgs -qaP --xml --out-path --show-trace --meta
3 packages added:
python27Packages.html-sanitizer (init at 1.9.1) python37Packages.html-sanitizer (init at 1.9.1) python38Packages.html-sanitizer (init at 1.9.1)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/cole/.cache/nixpkgs-review/rev-6f1cbf1c393983a7fe17375c964726cc97462d75-1/build.nix
3 packages built:
python27Packages.html-sanitizer python37Packages.html-sanitizer python38Packages.html-sanitizer

$ nix-shell /home/cole/.cache/nixpkgs-review/rev-6f1cbf1c393983a7fe17375c964726cc97462d75-1/shell.nix

[nix-shell:~/.cache/nixpkgs-review/rev-6f1cbf1c393983a7fe17375c964726cc97462d75-1]$
```

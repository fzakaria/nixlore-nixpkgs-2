From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tinycss2: remove failing lint test
Date: Wed, 01 Jul 2020 18:33:08 +0000
Message-ID: <91967.c652580751@nixpkgs.nixlore.dev>
In-Reply-To: <91967@nixpkgs.nixlore.dev>
References: <91967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91967#issuecomment-652580751
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

[colemickens@aarch64:~/nixpkgs]$ nixpkgs-review rev 'ad778fa7d00ecfd5a858321a0b4f151fa8dbc49c'
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/colemickens/.cache/nixpkgs-review/rev-ad778fa7d00ecfd5a858321a0b4f151fa8dbc49c-1/nixpkgs 55668eb671b915b49bcaaeec4518cc49d8de0a99
Preparing worktree (detached HEAD 55668eb671b)
Updating files: 100% (22017/22017), done.
HEAD is now at 55668eb671b inxi: 3.1.03-1 -> 3.1.04-1
$ nix-env -f /home/colemickens/.cache/nixpkgs-review/rev-ad778fa7d00ecfd5a858321a0b4f151fa8dbc49c-1/nixpkgs -qaP --xml --out-path --show-trace
^[[2~
$ git merge --no-commit ad778fa7d00ecfd5a858321a0b4f151fa8dbc49c
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/colemickens/.cache/nixpkgs-review/rev-ad778fa7d00ecfd5a858321a0b4f151fa8dbc49c-1/nixpkgs -qaP --xml --out-path --show-trace --meta
14 packages updated:
metasrht python3.7-CairoSVG python3.7-cssselect2 python3.7-pygal python3.7-tinycss2 python3.7-weasyprint python3.7-xml2rfc python3.8-CairoSVG python3.8-cssselect2 python3.8-pygal python3.8-tinycss2 python3.8-weasyprint python3.8-xml2rfc xml2rfc

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/colemickens/.cache/nixpkgs-review/rev-ad778fa7d00ecfd5a858321a0b4f151fa8dbc49c-1/build.nix
13 packages built:
python37Packages.cairosvg python37Packages.cssselect2 python37Packages.pygal python37Packages.tinycss2 python37Packages.weasyprint python37Packages.xml2rfc python38Packages.cairosvg python38Packages.cssselect2 python38Packages.pygal python38Packages.tinycss2 python38Packages.weasyprint xml2rfc sourcehut.metasrht

$ nix-shell /home/colemickens/.cache/nixpkgs-review/rev-ad778fa7d00ecfd5a858321a0b4f151fa8dbc49c-1/shell.nix

[nix-shell:~/.cache/nixpkgs-review/rev-ad778fa7d00ecfd5a858321a0b4f151fa8dbc49c-1]$
```

From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{ea,mainline}: {2557,953} -> {2690,992}
Date: Mon, 02 May 2022 13:38:21 +0000
Message-ID: <165472.c1114894585@nixpkgs.nixlore.dev>
In-Reply-To: <165472@nixpkgs.nixlore.dev>
References: <165472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165472#issuecomment-1114894585
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seriously, a 1.2M file that could just be fetched from a archive site? please switch to using a archive site
too bad its now permanently in the repo but at least once its deleted it wont be in a shallow clone

```
$ fd --type f --size "+1MiB"
pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
pkgs/applications/emulators/yuzu/compatibility-list.json
pkgs/desktops/gnome/extensions/extensions.json
pkgs/development/haskell-modules/hackage-packages.nix
pkgs/development/node-packages/node-packages.nix
pkgs/development/r-modules/cran-packages.nix
pkgs/servers/monitoring/prometheus/webui/webui/package-lock.json
pkgs/tools/typesetting/tex/texlive/pkgs.nix
pkgs/top-level/all-packages.nix
```

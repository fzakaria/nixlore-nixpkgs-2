From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: with stdenv.lib; in meta -> with lib;
Date: Sun, 10 Jan 2021 21:18:03 +0000
Message-ID: <108978.c757545570@nixpkgs.nixlore.dev>
In-Reply-To: <108978@nixpkgs.nixlore.dev>
References: <108978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108978#issuecomment-757545570
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output of

```
$ git diff --numstat HEAD^ | sort -n | tail -n30
2	2	pkgs/tools/X11/xvkbd/default.nix
2	2	pkgs/tools/X11/xwallpaper/default.nix
2	2	pkgs/tools/X11/xwinwrap/default.nix
3	3	pkgs/applications/audio/clementine/default.nix
3	3	pkgs/applications/misc/ape/default.nix
3	3	pkgs/applications/misc/plover/default.nix
3	3	pkgs/applications/networking/instant-messengers/salut-a-toi/requirements.nix
3	3	pkgs/applications/science/logic/coq/default.nix
3	3	pkgs/applications/video/kodi/plugins.nix
3	3	pkgs/development/tools/parsing/antlr/4.8.nix
3	3	pkgs/games/openxray/default.nix
3	3	pkgs/games/riko4/default.nix
3	3	pkgs/misc/vim-plugins/overrides.nix
3	3	pkgs/os-specific/linux/guvcview/default.nix
3	3	pkgs/servers/kippo/default.nix
3	3	pkgs/tools/package-management/nix-prefetch-scripts/default.nix
3	3	pkgs/tools/typesetting/tex/texlive/bin.nix
4	4	pkgs/applications/audio/dfasma/default.nix
4	4	pkgs/applications/misc/dockbarx/default.nix
4	4	pkgs/applications/misc/subsurface/default.nix
4	4	pkgs/applications/virtualization/qemu/default.nix
4	4	pkgs/misc/tmux-plugins/default.nix
5	5	pkgs/tools/text/gawk/default.nix
7	7	pkgs/applications/networking/znc/modules.nix
8	8	pkgs/applications/video/vdr/plugins.nix
9	9	pkgs/misc/vscode-extensions/default.nix
10	10	pkgs/applications/editors/jetbrains/default.nix
16	16	pkgs/applications/misc/octoprint/plugins.nix
26	26	pkgs/applications/editors/eclipse/plugins.nix
```

shows that there are only a few files which got more than two lines of changes.

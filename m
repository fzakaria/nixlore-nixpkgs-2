From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Thu, 07 Jul 2022 18:58:59 +0000
Message-ID: <177538.c1178083478@nixpkgs.nixlore.dev>
In-Reply-To: <177538@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#issuecomment-1178083478
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

list of files in which strictDeps will be enabled in separate PRs

`git diff --name-only @ @~5 | xargs rg --files-without-match "strictDeps"`

```
pkgs/tools/networking/networkmanager/default.nix
pkgs/development/libraries/tracker/default.nix
pkgs/development/libraries/polkit/default.nix
pkgs/development/libraries/pango/default.nix
pkgs/development/libraries/opencv/4.x.nix
pkgs/development/libraries/neon/default.nix
pkgs/development/libraries/libsoup/default.nix
pkgs/development/libraries/libsecret/default.nix
pkgs/development/libraries/libmanette/default.nix
pkgs/development/libraries/harfbuzz/default.nix
pkgs/development/libraries/gtk/3.x.nix
pkgs/development/libraries/gstreamer/ges/default.nix
pkgs/development/libraries/gstreamer/devtools/default.nix
pkgs/development/libraries/gstreamer/rtsp-server/default.nix
pkgs/development/libraries/geoclue/default.nix
pkgs/development/libraries/atk/default.nix
```

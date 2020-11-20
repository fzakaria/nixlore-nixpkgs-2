From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] treewide: Qt5.X -> Qt5.15 (when possible)
Date: Fri, 20 Nov 2020 20:32:09 +0000
Message-ID: <102840.r535756783@nixpkgs.nixlore.dev>
In-Reply-To: <102840@nixpkgs.nixlore.dev>
References: <102840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102840#pullrequestreview-535756783
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind rebasing on the lastest master, there's a few conflicts:

```
Auto-merging pkgs/top-level/all-packages.nix
CONFLICT (content): Merge conflict in pkgs/top-level/all-packages.nix
Auto-merging pkgs/top-level/aliases.nix
Auto-merging pkgs/games/pentobi/default.nix
Auto-merging pkgs/development/libraries/qt-5/5.15/default.nix
Removing pkgs/applications/gis/saga/opencv4.patch
Removing pkgs/applications/gis/saga/finite.patch
Removing pkgs/applications/gis/saga/clang_patch.patch
Automatic merge failed; fix conflicts and then commit the result.
https://github.com/NixOS/nixpkgs/pull/102840 failed to build
```

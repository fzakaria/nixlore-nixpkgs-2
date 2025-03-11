From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Tuxedo Control Center
Date: Tue, 11 Mar 2025 07:42:20 +0000
Message-ID: <132206.c2713007729@nixpkgs.nixlore.dev>
In-Reply-To: <132206@nixpkgs.nixlore.dev>
References: <132206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132206#issuecomment-2713007729
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a fork with the updated version https://github.com/sund3RRR/tuxedo-nixos

Everything works flawlessly with nixpkgs-23.05, nodejs-14 and electron-13.
Bumping the node or electron version is not possible due to build failure/incorrect app work.

`--enable-features=UseOzonePlatform --ozone-platform=wayland` also does not work for me because of
```
did not find extension DRI_Mesa version 1
failed to bind extensions
did not find extension DRI_Mesa version 1
failed to bind extensions
did not find extension DRI_Mesa version 1
failed to bind extensions
did not find extension DRI_Mesa version 1
failed to bind extensions
did not find extension DRI_Mesa version 1
failed to bind extensions
did not find extension DRI_Mesa version 1
failed to bind extensions
did not find extension DRI_Mesa version 1
failed to bind extensions
did not find extension DRI_Mesa version 1
failed to bind extensions
Failed to register global shortcut
zsh: trace trap (core dumped)  NIXOS_OZONE_WL=1  ./result/bin/tuxedo-control-center
```
but it works pretty well under XWayland.

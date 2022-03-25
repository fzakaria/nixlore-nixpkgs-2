From: "barinov274" <barinov274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unigine-valley: add desktop icon and change libGL to libglvnd
Date: Fri, 25 Mar 2022 07:06:24 +0000
Message-ID: <165743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165743
X-GitHub-Login: barinov274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
I decided to add a desktop icon and change libGL to libglvnd in this package like here https://github.com/NixOS/nixpkgs/commit/a0a4650d5426760c8693f47ddaae80fcf67982d6. 
There is an icon in $out/lib/unigine/valley/data/launcher/icon.png. "convert" from imagemagick package resizes it to 16x16 24x24...etc. and put in it relevant directories in $out/share/icons/hicolor. Then it creates an symlink on result of makeDesktopItem in $out/share/applications that creates a desktop icon.
The reason why i decided to change libGl to libglvnd is because that one handles multiple GPUs from different vendors properly.

###### Things done
Added desktop icon and changed libGL to libglvnd

- Built on platform(s)
  - [x] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165743
base-commit: b235fa2abc957923e7381bfca84f54bed453c6e9

From: "MyBeansAreBaked" <MyBeansAreBaked@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BeatSaberModManager: xdg-utils required for OneClick support
Date: Thu, 25 May 2023 17:49:24 +0000
Message-ID: <234039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234039
X-GitHub-Login: MyBeansAreBaked
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
BeatSaberModManager does not launch without having xdg-utils installed.


### Steps to reproduce
Add BeatSaberModManager to package list, but not xdg-utils, try to run it. It exits with error code 255.
A log file is created containing:
`An error occurred trying to start process 'xdg-mime'`

run in `nix-shell -p xdg-utils`, and it runs with no issue.

I would make a PR, but when I tried to build the package, I got `error: attribute 'systemToDotnetRid' missing` and do not have time right now to debug.

ping maintainer: @Atemu 

Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234039

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cant get pcloud appimage to work on nixos neighter from the package or the app image itself. Help!
Date: Sat, 24 Jun 2023 23:47:40 +0000
Message-ID: <239661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239661
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really dependant on running pcloud appimage on my machine, but it does not work because its probably looking for library paths not present.

appimage-run pcloud
Error: Dynamic Linking Error: libfuse.so.2: cannot
open shared object file: No such file or directory


I've downloaded libfuse and tried linking to it from various locations without any luck. And please dont mention rsync. I know it works but its slow... I've tried many settings with rsync

Is there anything I can do to make it work, and is there anything we can to do make the package more reproducible?

CC a few people I know that probably have gotten it to work @239 @R-VdP @risicle

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239661

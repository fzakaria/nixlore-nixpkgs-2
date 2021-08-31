From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AdoptOpenJDK should build from source
Date: Tue, 31 Aug 2021 16:03:29 +0000
Message-ID: <136308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136308
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
AdoptOpenJDK builds by downloading a prebuilt binary --
This would seem to be in direct contradiction of the spirit of Nixpkgs to encode build recipes for how to build software from scratch.

You lose all the build-time dependency information since you are merely downloading prebuilt binaries.
You can see the URLs listed here:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/adoptopenjdk-bin/sources.json

CC some people I see in the commit history: @raboof @lopsided98 @taku0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136308

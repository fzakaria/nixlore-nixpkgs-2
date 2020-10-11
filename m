From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager-qt: Add patch to rename variables
Date: Sun, 11 Oct 2020 12:06:05 +0000
Message-ID: <99383.c706694981@nixpkgs.nixlore.dev>
In-Reply-To: <99383@nixpkgs.nixlore.dev>
References: <99383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99383#issuecomment-706694981
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected release-20.09 with the commit cherry-picked on top until arrived at ce4eb0b79b3b8e830d40345fb6457fac6ca9a9ec
```
ce4eb0b79b3b8e830d40345fb6457fac6ca9a9ec is the first bad commit
commit ce4eb0b79b3b8e830d40345fb6457fac6ca9a9ec
Author: Thomas Tuegel <ttuegel@mailbox.org>
Date:   Mon Sep 7 20:54:54 2020 -0500

    plasma5: pin to qt512

 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

```

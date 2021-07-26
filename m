From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Mon, 26 Jul 2021 02:33:12 +0000
Message-ID: <126141.c886326565@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-886326565
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(We were discussing it a bit in direct messages.)

In turn, Nix (2.3) was bumped only a few days before this issue was opened.

 - #125259
 - #125447

I can't believe reverting those and going back to 2.3.11 is going to cause more issues than breaking the installer.

My recommendation would be to revert this bump, and wait until ~~2.3.13~~ 2.3.15 drops with a fix.

* * *

We would still be left with some kind of blind spot to *whatever caused this issue* with the installer. Not sure if there's anything we can do to harden the installer tests to spot future similar regressions.

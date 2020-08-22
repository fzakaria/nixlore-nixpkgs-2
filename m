From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] initrd: cross compile fix
Date: Sat, 22 Aug 2020 16:40:18 +0000
Message-ID: <96005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make `initrd` building logic cross friendly, see discussion [here](https://github.com/NixOS/nixpkgs/pull/92964).
I hope this is the right way to go about it, I have zero experience with cross.

As a side effect this makes for a somewhat cleaner interface to `initrd` compression options, which also get exposed (the `compressor` option was marked as internal before this).

###### Things done

Did some basic testing on my local machine playing with `xz` compression and compression levels.
Sadly I don't have the setup to quickly test cross compiling though..

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96005
base-commit: c2a75a80418a452a1d05a9b5f0fd4f6c9308696a

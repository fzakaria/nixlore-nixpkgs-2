From: "sucrecacao" <sucrecacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ld doesn't find libevent
Date: Wed, 26 Aug 2020 10:06:35 +0000
Message-ID: <96356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96356
X-GitHub-Login: sucrecacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to compile a crystal binary, but it couldn't find the libevent library that I installed with nix.
I found the solution by adding an alias the library with the following symlink:
`sudo ls -s /lib/x86_64-linux-gnu/libevent-2.1.so.6 /lib/x86_64-linux-gnu/libevent.so`

For more details: https://github.com/alexherbo2/snippets/issues/1

So the problem is solved and this could be closed. But I already encountered similar library problem with nix, so I'm wondering if I am missing something when I'm installing package  or is it nix that miss creating the right symlink ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96356

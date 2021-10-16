From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc: Missing `mtrace` script
Date: Sat, 16 Oct 2021 23:26:51 +0000
Message-ID: <141924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141924
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* https://command-not-found.com/mtrace
* https://man7.org/linux/man-pages/man1/mtrace.1.html

`mtrace` is a perl script that comes with `glibc` that processes the output of the [`mtrace()`](https://man7.org/linux/man-pages/man3/mtrace.3.html) function, showing malloc/free invocations.

It seems that `mtrace` is missing from the nixos packaging of glibc.

It would be great to have this packaged.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141924

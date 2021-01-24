From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux kernel 5.10.5 hardened: changed extra
Date: Sun, 24 Jan 2021 08:04:59 +0000
Message-ID: <110667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110667
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In kerel hardened patch changed extra suffics from `.a` to `-hardened1`
https://github.com/anthraxx/linux-hardened/commit/9e313d9cd26cb69212a7e8632ae5d755a9eedd97
Result `uname -a`
```
Linux tech 5.10.10-hardened1-hardened #1-NixOS SMP Sat Jan 23 15:04:06 UTC 2021 x86_64 GNU/Linux
```
Need remove suffics `hardened` or `hardened1`?
cc @NeQuissimus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110667

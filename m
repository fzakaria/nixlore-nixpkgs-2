From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ardour build broken due to glib update
Date: Sun, 16 May 2021 22:01:44 +0000
Message-ID: <123295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123295
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Ardour does not build against glib 2.68

Ubuntu also hit this:
https://bugs.launchpad.net/ubuntu/+source/ardour/+bug/1921796

It will only be fixed in version 6.7, the released 6.6 still has the problem. The nix package is at 6.5.
I tried changing the version to the latest commit from master and it works, but I don't know what's the desired fix, use master or backport the fix, or wait.

(I think there are more commits but that's the fix:
https://github.com/Ardour/ardour/commit/cc7b8b1bc5fb19e0ec5e476741c55627d4b62ba9
)

**To Reproduce**
Install/build ardour on the unstable channel.

https://nix-cache.s3.amazonaws.com/log/h497siighm730bkpipp8r0pza8m59k6b-ardour-6.5.drv

**Notify maintainers**
@goibhniu
@magnetophon
@mitchmindtree

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123295

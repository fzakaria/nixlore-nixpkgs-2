From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python's ctypes broken on macOS Big Sur
Date: Thu, 26 Nov 2020 14:20:37 +0000
Message-ID: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python's ctypes support is broken on macOS Big Sur. This currently affects nixpkgs. Here's an example with `python3.8-regex`:

https://gist.github.com/dhess/e1b2662a6732618b252096e0de3a04d4

This has been fixed in CPython trunk and backported to 3.9:

https://github.com/python/cpython/pull/22855
https://github.com/python/cpython/pull/23295

Unfortunately, it's not yet been backported to 3.8, which is the default `python3Packages` set in `nixpkgs`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105038

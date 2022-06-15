From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wxcam: Remove
Date: Wed, 15 Jun 2022 17:11:23 +0000
Message-ID: <177781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177781
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta.homepage` still exists but shows that the current version is from
2011.

```
$ wxcam
Fatal Error: Mismatch between the program and library build versions detected.
The library used 2.8 (no debug,Unicode,compiler with C++ ABI 1016,wx containers,compatible with 2.6),
and your program used 2.8 (no debug,Unicode,compiler with C++ ABI 1014,wx containers,compatible with 2.6).
Aborted (core dumped)
```

See #39976.

@AndersonTorres

---
GitHub: https://github.com/NixOS/nixpkgs/pull/177781
base-commit: b1957596ff1c7aa8c55c4512b7ad1c9672502e8e

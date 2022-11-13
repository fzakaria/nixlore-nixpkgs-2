From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libsegfault: init unstable-2022-11-13
Date: Sun, 13 Nov 2022 02:41:22 +0000
Message-ID: <200971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200971
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be used as follows to get the backtrace on crash during tests:

```nix
preCheck = ''
  export LD_PRELOAD=${libsegfault}/lib/libsegfault.so
  export SEGFAULT_SIGNALS=all
'';
```

https://github.com/jonathanpoelen/libsegfault

---
GitHub: https://github.com/NixOS/nixpkgs/pull/200971
base-commit: 598cf2090c6f8b88c0518057e791d2b5584dd9b1

From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: installed package ghc-9.0.1 is broken due to missing package exceptions-0.10.4
Date: Thu, 29 Jul 2021 12:25:48 +0000
Message-ID: <131946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131946
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I encountered this while converting a stack project via haskell.nix that used ghc-tcplugins-extra, and it seems due to the dependency on ghc-9.0.1. This seems due to upstream nixpkgs, but I could be wrong of course.

```
Error:
    The following packages are broken because other packages they depend on are missing. These broken packages must be rebuilt before they can be used.
installed package ghc-9.0.1 is broken due to missing package exceptions-0.10.4
```

Here is a repo reproducing the behaviour.

https://github.com/locallycompact/haskell-nix-ghc-bug

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131946

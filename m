From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't recompile xmonad.
Date: Wed, 11 Aug 2021 05:04:59 +0000
Message-ID: <133455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133455
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello and sorry to ask such a minor thing. Basically I can't recompile xmonad. As I haven't tried doing this in a very long time, I can't say if it stoped working when I switched my nixos config to flakes, when stack broke at some point and I stopped using it or after updating to 21.05 (I think it's maybe the last one). I tried many recipies spread over the internet, but still I can't get it to work and also I can't find any oficial/recent/working docs to start from scratch. Sorry for the spam if I missed something.

Error: 
```
xmonad.hs:1:1: error:
    Could not load module ‘XMonad’
    It is a member of the hidden package ‘xmonad-0.15’.
    You can run ‘:set -package xmonad’ to expose it.
    (Note: this unloads all the modules in the current scope.)
    Use -v (or `:set -v` in ghci) to see a list of the files searched for.
  |
1 | import XMonad
  | ^^^^^^^^^^^^^
```

Config:
```
    windowManager.xmonad = {
      enable = true;
      enableContribAndExtras = true;
    };
     displayManager.defaultSession = "none+xmonad";
```

Adding ghc and haskellPackages.xmonad to environment.systemPackages seems to have no effect on this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133455

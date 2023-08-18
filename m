From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.minichain: init at 0.3.3
Date: Fri, 18 Aug 2023 14:11:12 +0000
Message-ID: <248195.c1683980407@nixpkgs.nixlore.dev>
In-Reply-To: <248195@nixpkgs.nixlore.dev>
References: <248195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248195#issuecomment-1683980407
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > Executing pytestCheckPhase
       > ============================= test session starts ==============================
       > platform linux -- Python 3.10.12, pytest-7.4.0, pluggy-1.2.0
       > rootdir: /build/minichain-0.3.3
       > plugins: devtools-0.11.0, anyio-3.7.0
       > collected 0 items                                                              
       >
       > ============================ no tests ran in 0.01s =============================
       > /nix/store/rk3g4mxrs84bv1vanqnzpdkhm73ksr0z-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/cmbin6brgf1y8gahij5bry4g0h1fqv4r-python3.10-minichain-0.3.3.drv'.
```
The source fetched from PyPI may not contain any tests.

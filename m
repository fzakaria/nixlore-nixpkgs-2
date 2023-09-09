From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxHook: Fix cross compilation
Date: Sat, 09 Sep 2023 17:07:52 +0000
Message-ID: <249157.c1712556688@nixpkgs.nixlore.dev>
In-Reply-To: <249157@nixpkgs.nixlore.dev>
References: <249157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249157#issuecomment-1712556688
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hooks/default change no longer necessary since https://github.com/NixOS/nixpkgs/pull/247245

```
nix-repl> pkgsCross.aarch64-multiplatform.__splicedPackages.python3Packages.sphinxHook.__spliced
{ buildBuild = «derivation /nix/store/85jbgw8qis73zzjb8jr42zm375m8r7nk-python3.10-sphinx-hook.drv»; buildHost = «derivation /nix/store/85jbgw8qis73zzjb8jr42zm375m8r7nk-python3.10-sphinx-hook.drv»; buildTarget = «derivation /nix/store/85jbgw8qis73zzjb8jr42zm375m8r7nk-python3.10-sphinx-hook.drv»; hostHost = «derivation /nix/store/dc6yabkisig7aifmvgynz41wni6jzbcf-python3.10-sphinx-hook.drv»; hostTarget = «derivation /nix/store/dc6yabkisig7aifmvgynz41wni6jzbcf-python3.10-sphinx-hook.drv»; }
```

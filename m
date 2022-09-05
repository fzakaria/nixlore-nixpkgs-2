From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seqtk: init at 1.3
Date: Mon, 05 Sep 2022 14:04:00 +0000
Message-ID: <189674.c1237087259@nixpkgs.nixlore.dev>
In-Reply-To: <189674@nixpkgs.nixlore.dev>
References: <189674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189674#issuecomment-1237087259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 id: macstadium-x86-44911362 ╱ system: x86_64-darwin ╱
Cannot nix-instantiate `seqtk.passthru.tests' because:
error: attribute 'tests' in selection path 'seqtk.passthru.tests' not found
this derivation will be built:
  /nix/store/fjpp8i7k4myvqkiqi8mj4xcvvacx8k3q-seqtk-1.3.drv
building '/nix/store/fjpp8i7k4myvqkiqi8mj4xcvvacx8k3q-seqtk-1.3.drv'...
unpacking sources
unpacking source archive /nix/store/z0c2xkca8y3jb7b45619ifwkfa8mnkiv-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/0mla8zh94c2a15vkzllb20saml52149p-bash-5.1-p16/bin/bash
gcc -g -Wall -O2 -Wno-unused-function seqtk.c -o seqtk -lz -lm
/nix/store/0mla8zh94c2a15vkzllb20saml52149p-bash-5.1-p16/bin/bash: line 1: gcc: command not found
make: *** [Makefile:8: seqtk] Error 127
```

Either we use gccStdenv or mark it disable on darwin.

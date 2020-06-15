From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: recompile bytecode for reproducibility
Date: Mon, 15 Jun 2020 10:41:56 +0000
Message-ID: <90208.c644051108@nixpkgs.nixlore.dev>
In-Reply-To: <90208@nixpkgs.nixlore.dev>
References: <90208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90208#issuecomment-644051108
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gtk-doc` fails with
```
pythonRecompileBytecodePhase
find: ‘/nix/store/i5cla9rwy1kaakwy7k4vdjgrlw6qawrj-gtk-doc-1.32/lib/python3.8/site-packages’: No such file or directory
builder for '/nix/store/7clc8qpva22qcq06w0fw9hiccicfziiv-gtk-doc-1.32.drv' failed with exit code 1
```
https://hydra.nixos.org/build/122153227

For now I'll pass

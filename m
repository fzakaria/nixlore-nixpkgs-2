From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nqc: init at 3.1.r6
Date: Sun, 23 Oct 2022 12:08:37 +0000
Message-ID: <196026.c1288097939@nixpkgs.nixlore.dev>
In-Reply-To: <196026@nixpkgs.nixlore.dev>
References: <196026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196026#issuecomment-1288097939
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 196026` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nqc
```
error: hash mismatch in fixed-output derivation '/nix/store/yaary5b43dfay9pgx17nmigyj4bh41b5-nqc-01-Linux_usb_and_tcp.diff.drv':
         specified: sha256-eU1Poa9vVZiNKa3xuq4Z1FHN96YI/I4hrGoGlUvpr3w=
            got:    sha256-UZmmhhhfLAUus36TOBhiDQ8KUeEdYhGHVFwqKqDIqII=
error: 1 dependencies of derivation '/nix/store/fldh7b59bhg6z367f60dqbbn15gsbhps-nqc-3.1.r6.drv' failed to build
```
You need to regenerate hashes.

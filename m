From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [22.11] vault: 1.12.1 -> 1.12.4, vault-bin: 1.12.0 -> 1.12.4
Date: Fri, 31 Mar 2023 20:37:44 +0000
Message-ID: <221841.c1492581873@nixpkgs.nixlore.dev>
In-Reply-To: <221841@nixpkgs.nixlore.dev>
References: <221841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221841#issuecomment-1492581873
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a different hash for `vault-bin` on macos x86_64:

```
error: hash mismatch in fixed-output derivation '/nix/store/wy3wdp9j3w1ii8pw441c2vjk3x1malpw-source.drv':
         specified: sha256-tVploK3n3ZBViQxgipP1QXbAddMVZsK2/4Cr2lOBz0k=
            got:    sha256-N8mTiDI0VyfVm/mFUgSVPyMR5RgVeTlrVDPUXYEd6o4=
error: 1 dependencies of derivation '/nix/store/rwhi1n4gmpz0v98sd3hl5gmy3z4j1r61-vault-bin-1.12.4.drv' failed to build
```

@ofborg build vault-bin

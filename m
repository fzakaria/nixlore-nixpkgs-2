From: "bsima" <bsima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmni{,srv}: init at 2021-03-26
Date: Tue, 30 Mar 2021 14:45:46 +0000
Message-ID: <118056.c810322055@nixpkgs.nixlore.dev>
In-Reply-To: <118056@nixpkgs.nixlore.dev>
References: <118056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118056#issuecomment-810322055
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 package failed to build:
>   - gmnisrv

Idk why this is failing.... works on my machine...

```
hash mismatch in fixed-output derivation '/nix/store/3x2sr2197wl8ni9bmgaf33lnj3jmaahj-source':
  wanted: sha256:1n0iiz6gd3dmv1r7i6437zmrv0vim69fc0haqfvagd4y20hy5s8z
  got:    sha256:1d9rjx0s092yfzjxd2yvzixhqgg883nlnmsysgp21w75n2as354n
```

Both of these sha's work for me... I seem to recall that there are some weird bugs with the nix tarball cache, and maybe this is an instance of such?

Anyway I'll use the `1d9rjx` sha that the build server wants.

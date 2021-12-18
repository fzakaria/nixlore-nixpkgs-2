From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1: 1.1.1l -> 1.1.1m
Date: Sat, 18 Dec 2021 14:10:57 +0000
Message-ID: <150733.c997207967@nixpkgs.nixlore.dev>
In-Reply-To: <150733@nixpkgs.nixlore.dev>
References: <150733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150733#issuecomment-997207967
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/1i3y3irby62hapfa0ljasld2l12bp40d-openssl-1.1.1m.drv' failed with exit code 1; last 10 log lines:
  applying patch /nix/store/2cqnhs2ds0gn7xrq0zcwbj7gsv6l5xr7-use-etc-ssl-certs-darwin.patch
  patching file include/internal/cryptlib.h
  applying patch /nix/store/zj80b7imvm8s8dsnnnnyyyxmm7bfk0z4-macos-yosemite-compat.patch
  patching file crypto/rand/rand_unix.c
  Reversed (or previously applied) patch detected!  Assume -R? [n]
  Apply anyway? [n]
  Skipping patch.
  2 out of 2 hunks ignored -- saving rejects to file crypto/rand/rand_unix.c.rej
  patching file include/crypto/rand.h
  Hunk #1 succeeded at 30 with fuzz 2 (offset 10 lines).
cannot build derivation '/nix/store/4rjcnjfhj0dgw2rci6m6xz6ckkrd49kk-libkrb5-1.18.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/36nnvhpvlxl1n9dp4m6v3biv0ipzq65k-libssh2-1.10.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h4lyvmysvf23gj42scxqx0940vdic9rc-nghttp2-1.43.0.drv': 1 dependencies couldn't be built
```

ofborg appears to have same issue.

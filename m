From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRockPro64: Fix boot hanging
Date: Sat, 05 Jun 2021 19:29:26 +0000
Message-ID: <125730.c855285145@nixpkgs.nixlore.dev>
In-Reply-To: <125730@nixpkgs.nixlore.dev>
References: <125730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125730#issuecomment-855285145
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How odd... @lopsided98 any clue as to why the hash would be broken? cc #123996

```
trying https://github.com/ARM-software/arm-trusted-firmware/archive/v2.5.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   139  100   139    0     0    985      0 --:--:-- --:--:-- --:--:--   992
100 5377k    0 5377k    0     0  5935k      0 --:--:-- --:--:-- --:--:-- 7507k
unpacking source archive /build/v2.5.tar.gz
hash mismatch in fixed-output derivation '/nix/store/mfkravj8bl46xk78ihwin9w0fan8fvkj-source':
  wanted: sha256:1zbn9yklxiqd0k9b4yc30xxpww6p86vp02lqf4cpsqjqlpfxkz59
  got:    sha256:0w3blkqgmyb5bahlp04hmh8abrflbzy0qg83kmj1x9nv4mw66f3b
```

https://hydra.nixos.org/build/144118056 → https://nix-cache.s3.amazonaws.com/log/kcaiki8536ysgiss5mhm94y770m3c0bj-source.drv

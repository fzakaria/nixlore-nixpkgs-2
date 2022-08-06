From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymoo: init at 0.6.0
Date: Sat, 06 Aug 2022 01:14:40 +0000
Message-ID: <183018.c1207115346@nixpkgs.nixlore.dev>
In-Reply-To: <183018@nixpkgs.nixlore.dev>
References: <183018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183018#issuecomment-1207115346
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
 nix-build . -A python39Packages.pymoo
these 2 derivations will be built:
  /nix/store/gnsablq2bf54v1mdgg1ikiqi48vz5n54-source.drv
  /nix/store/65f0vzlff0x90yn6036r7qpl3rwkhq2f-python3.9-pymoo-0.5.0.drv
building '/nix/store/gnsablq2bf54v1mdgg1ikiqi48vz5n54-source.drv'...

trying https://github.com/anyoptimization/pymoo/archive/0.5.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 8186k    0 8186k    0     0  1820k      0 --:--:--  0:00:04 --:--:-- 2125k
unpacking source archive /build/0.5.0.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/gnsablq2bf54v1mdgg1ikiqi48vz5n54-source.drv':
         specified: sha256-uS/gRHI8JrXspkms2hlIQNtMiF6N/pMkVmtBzZTMJ2Q=
            got:    sha256-tklnoiWOE5J67Y9DTIbUgUZgLbhDPp6mMfZ1XKhWFPw=
```

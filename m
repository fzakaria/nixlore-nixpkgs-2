From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub-batch: init at 0.3.0
Date: Mon, 11 Jan 2021 01:06:18 +0000
Message-ID: <108951.c757578833@nixpkgs.nixlore.dev>
In-Reply-To: <108951@nixpkgs.nixlore.dev>
References: <108951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108951#issuecomment-757578833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin:

```
these derivations will be built:
  /nix/store/y5jjywji0rl94rka042lgplxkxamgppc-source.drv
  /nix/store/9ilsz8cackl7ry89a3ylr2wlrs746f6h-sub-batch-0.3.0-vendor.tar.gz.drv
  /nix/store/g4fpfs3glx2fgw4kkphs75vivb9ld23n-sub-batch-0.3.0.drv
building '/nix/store/y5jjywji0rl94rka042lgplxkxamgppc-source.drv'...

trying https://github.com/kl/sub-batch/archive/631bd6e2d931f8a8e12798f4b6460739a14bcfff.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   154  100   154    0     0    252      0 --:--:-- --:--:-- --:--:--   251
100 29976    0 29976    0     0  29131      0 --:--:--  0:00:01 --:--:-- 29131
unpacking source archive /private/tmp/nix-build-source.drv-0/631bd6e2d931f8a8e12798f4b6460739a14bcfff.tar.gz
tar: sub-batch-631bd6e2d931f8a8e12798f4b6460739a14bcfff/tests/rename_invalid_utf8/\322\374\354\322\374\253\322\374\345\365\242\362\332\372\203\322\374\246\322\374\203\264+\203\264+\34201.srt: Cannot open: Illegal byte sequence
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /private/tmp/nix-build-source.drv-0/631bd6e2d931f8a8e12798f4b6460739a14bcfff.tar.gz
builder for '/nix/store/y5jjywji0rl94rka042lgplxkxamgppc-source.drv' failed with exit code 1
cannot build derivation '/nix/store/g4fpfs3glx2fgw4kkphs75vivb9ld23n-sub-batch-0.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/g4fpfs3glx2fgw4kkphs75vivb9ld23n-sub-batch-0.3.0.drv' failed
```

From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.7.29123.0808 -> 5.7.31792.0820
Date: Mon, 23 Aug 2021 07:46:24 +0000
Message-ID: <135110.c903524426@nixpkgs.nixlore.dev>
In-Reply-To: <135110@nixpkgs.nixlore.dev>
References: <135110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135110#issuecomment-903524426
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a hash mismatch error:

```
nix-build -A zoom-us -o zoom https://github.com/r-ryantm/nixpkgs/archive/1c8e76c724ed8d8db0675bece18f8521ca8c3fe6.tar.gz
unpacking 'https://github.com/r-ryantm/nixpkgs/archive/1c8e76c724ed8d8db0675bece18f8521ca8c3fe6.tar.gz'...
these derivations will be built:
  /nix/store/9lrx02qlvrcv9kz39nd5b49bkc2kyhvj-zoom_x86_64.pkg.tar.xz.drv
  /nix/store/k842vdl6znh5k9x3k1750ryh6wcwkx5i-zoom-5.7.31792.0820.drv
these paths will be fetched (0.00 MiB download, 0.01 MiB unpacked):
  /nix/store/xbjshizjf93wrac1h4wb8l8n73cd59rv-hook
  /nix/store/zhqm0pv85k0w49p307x67mf43hz6rnlq-hook
copying path '/nix/store/zhqm0pv85k0w49p307x67mf43hz6rnlq-hook' from 'https://cache.nixos.org'...
building '/nix/store/9lrx02qlvrcv9kz39nd5b49bkc2kyhvj-zoom_x86_64.pkg.tar.xz.drv'...
copying path '/nix/store/xbjshizjf93wrac1h4wb8l8n73cd59rv-hook' from 'https://cache.nixos.org'...

trying https://zoom.us/client/5.7.31792.0820/zoom_x86_64.pkg.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
100 59.2M  100 59.2M    0     0  8281k      0  0:00:07  0:00:07 --:--:-- 11.7M
hash mismatch in fixed-output derivation '/nix/store/040ggimn3jqa6i57hhn99fbwsssnl3r2-zoom_x86_64.pkg.tar.xz':
  wanted: sha256:193za6s5snmkvk04vcgs8yvlmkpgpwdgyspm1g7za9z0i0zp48r8
  got:    sha256:16p8wn67hb6p9rn684bbpwz8w5knyqw9rv2nnw6cwg949qjv43lm
cannot build derivation '/nix/store/k842vdl6znh5k9x3k1750ryh6wcwkx5i-zoom-5.7.31792.0820.drv': 1 dependencies couldn't be built
error: build of '/nix/store/k842vdl6znh5k9x3k1750ryh6wcwkx5i-zoom-5.7.31792.0820.drv' failed
```

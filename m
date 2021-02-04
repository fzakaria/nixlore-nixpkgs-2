From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia failed to build for linux-5.10.11
Date: Thu, 04 Feb 2021 03:13:05 +0000
Message-ID: <111727.c772994608@nixpkgs.nixlore.dev>
In-Reply-To: <111727@nixpkgs.nixlore.dev>
References: <111727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111727#issuecomment-772994608
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changing to 'services.xserver.videoDrivers = [ "nvidiaBeta" ];' does not fix as nvidia is using same drivers as non Beta.
```sh
make[2]: *** [/nix/store/fp2zqza2zczys0x06sfwkggx9p0p784f-linux-5.10.11-dev/lib/modules/5.10.11/source/Makefile:1805: /build/kernel] Error 2
make[2]: Leaving directory '/nix/store/fp2zqza2zczys0x06sfwkggx9p0p784f-linux-5.10.11-dev/lib/modules/5.10.11/build'
make[1]: *** [Makefile:185: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/fp2zqza2zczys0x06sfwkggx9p0p784f-linux-5.10.11-dev/lib/modules/5.10.11/source'
make: *** [Makefile:81: modules] Error 2
builder for '/nix/store/9jzpm2lkp7rqjxfgbp3jc3naasadn3px-nvidia-x11-455.38-5.10.11.drv' failed with exit code 2
cannot build derivation '/nix/store/hdx38km73z0fzn1471nfjd6maq4avcj1-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p7f6k8h71nq09jxp4l265qmm0fqi2964-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aic1yyh6258iq1z4ds21cd8rwdnz2jif-linux-5.10.11-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sgmvkc5hi0n5cyqj99h2lrr7c0n1fr2q-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ab7rzcasqkyd6yp39lrvxf3vpg2bbs8z-nixos-system-p53-nixos-20.09.2936.90cec09c364.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ab7rzcasqkyd6yp39lrvxf3vpg2bbs8z-nixos-system-p53-nixos-20.09.2936.90cec09c364.drv' failed
```

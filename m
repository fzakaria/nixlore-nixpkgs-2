From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QMK tools update
Date: Mon, 18 Jan 2021 02:32:26 +0000
Message-ID: <109639.c761939970@nixpkgs.nixlore.dev>
In-Reply-To: <109639@nixpkgs.nixlore.dev>
References: <109639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109639#issuecomment-761939970
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error log:

> arm-none-eabihf-stage-static-gcc-debug> echo timestamp > stmp-int-hdrs
> arm-none-eabihf-stage-static-gcc-debug> /build/build/./gcc/xgcc -B/build/build/./gcc/ -xc -nostdinc /dev/null -S -o /dev/null -fself-test=../../gcc-10.2.0/gcc/testsuite/selftests
> arm-none-eabihf-stage-static-gcc-debug> cc1: error: '-mfloat-abi=hard': selected processor lacks an FPU
> arm-none-eabihf-stage-static-gcc-debug> cc1: note: self-tests are not enabled in this build
> arm-none-eabihf-stage-static-gcc-debug> make[2]: *** [../../gcc-10.2.0/gcc/c/Make-lang.in:124: s-selftest-c] Error 1
> arm-none-eabihf-stage-static-gcc-debug> rm gcc.pod
> arm-none-eabihf-stage-static-gcc-debug> make[2]: Leaving directory '/build/build/gcc'
> arm-none-eabihf-stage-static-gcc-debug> make[1]: *** [Makefile:4372: all-gcc] Error 2
> arm-none-eabihf-stage-static-gcc-debug> make[1]: Leaving directory '/build/build'
> arm-none-eabihf-stage-static-gcc-debug> make: *** [Makefile:939: all] Error 2
> avr-stage-static-gcc-debug> checking for stdint.h... no
> error: --- Error --- nix-daemon
> builder for '/nix/store/h358kr3mxcl4sqcb2c9z0nwqbl1xcmza-arm-none-eabihf-stage-static-gcc-debug-10.2.0.drv' failed with exit code 2; last 10 log lines:
>   echo timestamp > stmp-int-hdrs
>   /build/build/./gcc/xgcc -B/build/build/./gcc/ -xc -nostdinc /dev/null -S -o /dev/null -fself-test=../../gcc-10.2.0/gcc/testsuite/selftests
>   cc1: error: '-mfloat-abi=hard': selected processor lacks an FPU
>   cc1: note: self-tests are not enabled in this build
>   make[2]: *** [../../gcc-10.2.0/gcc/c/Make-lang.in:124: s-selftest-c] Error 1
>   rm gcc.pod
>   make[2]: Leaving directory '/build/build/gcc'
>   make[1]: *** [Makefile:4372: all-gcc] Error 2
>   make[1]: Leaving directory '/build/build'
>   make: *** [Makefile:939: all] Error 2
> error: --- Error --- nix-daemon
> 1 dependencies of derivation '/nix/store/3a9hwl9kvqp2vnzgih3pmp6k91qnqmql-arm-none-eabihf-stage-static-gcc-debug-wrapper-10.2.0.drv' failed to build
> error: --- Error --- nix-daemon
> 1 dependencies of derivation '/nix/store/bg7rqr7gn3wz4bpx0g8pscci99h5b37f-stdenv-linux.drv' failed to build
> error: --- Error --- nix-daemon
> 1 dependencies of derivation '/nix/store/cyyqz1maq9ak0jnlbak9yid19zfp0bpd-newlib-3.3.0-arm-none-eabihf.drv' failed to build
> error: --- Error --- nix-daemon
> 1 dependencies of derivation '/nix/store/d9npghga1ar6n7977yl13b1y1w5cj6r8-arm-none-eabihf-stage-final-gcc-debug-wrapper-10.2.0.drv' failed to build
> error: --- Error --- nix-daemon
> 1 dependencies of derivation '/nix/store/npgrkv833xmzwc72phwp6g5x7b71i660-qmk_firmware-0.6.144.drv' failed to build
> error: --- Error -------------------------------------------------------------------------------------------------------------------------------- nix
> error: --- Error --- nix-daemon
> 1 dependencies of derivation '/nix/store/s01w3yj31yyj0zilsimibfcsw6is1kax-qmk_cli-0.0.39.drv' failed to build
>

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_5_10_hardened.kernel: fix build
Date: Thu, 28 Oct 2021 21:33:34 +0000
Message-ID: <143168.r792448489@nixpkgs.nixlore.dev>
In-Reply-To: <143168@nixpkgs.nixlore.dev>
References: <143168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143168#pullrequestreview-792448489
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This still failes for me:

```
$ nix log /nix/store/s3sn9miphrg44h1pdjqxc5070ymvpgk5-linux-config-5.10.75.drv
...
sh: ../scripts/ld-version.sh: not found
init/Kconfig:39: syntax error
init/Kconfig:38: invalid statement
make[2]: *** [../scripts/kconfig/Makefile:81: defconfig] Error 1
make[1]: *** [/build/linux-5.10.75/Makefile:603: defconfig] Error 2
make[1]: Leaving directory '/build/linux-5.10.75/build'
make: *** [Makefile:185: __sub-make] Error 2
make: Leaving directory '/build/linux-5.10.75'
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnushogi: fix build
Date: Wed, 24 May 2023 09:24:25 +0000
Message-ID: <233736.c1560762802@nixpkgs.nixlore.dev>
In-Reply-To: <233736@nixpkgs.nixlore.dev>
References: <233736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233736#issuecomment-1560762802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please mark broken on darwin

```

this derivation will be built:
  /nix/store/ynkdj7r87lfw7ysim3d9kird0pxnxpv2-gnushogi-1.4.2.drv
this path will be fetched (0.37 MiB download, 0.37 MiB unpacked):
  /nix/store/2a9cf6lmjbmkgyzkxdn3lpmjnlnm59r4-gnushogi-1.4.2.tar.gz
copying path '/nix/store/2a9cf6lmjbmkgyzkxdn3lpmjnlnm59r4-gnushogi-1.4.2.tar.gz' from 'https://cache.nixos.org'...
building '/nix/store/ynkdj7r87lfw7ysim3d9kird0pxnxpv2-gnushogi-1.4.2.drv'...
unpacking sources
unpacking source archive /nix/store/2a9cf6lmjbmkgyzkxdn3lpmjnlnm59r4-gnushogi-1.4.2.tar.gz
source root is gnushogi-1.4.2
setting SOURCE_DATE_EPOCH to timestamp 1392669019 of file gnushogi-1.4.2/win32/Makefile
patching sources
configuring
configure flags: --prefix=/nix/store/y3197j3amzgca4549780w9vdv4i58idw-gnushogi-1.4.2
configure: C compiler
checking for gcc... clang
checking whether the C compiler works... no
configure: error: in `/private/tmp/nix-build-gnushogi-1.4.2.drv-0/gnushogi-1.4.2':
configure: error: C compiler cannot create executables
See `config.log' for more details
error: builder for '/nix/store/ynkdj7r87lfw7ysim3d9kird0pxnxpv2-gnushogi-1.4.2.drv' failed with exit code 77;
```

From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.104 -> 2.4.105
Date: Wed, 07 Apr 2021 16:39:30 +0000
Message-ID: <118733.c815059566@nixpkgs.nixlore.dev>
In-Reply-To: <118733@nixpkgs.nixlore.dev>
References: <118733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118733#issuecomment-815059566
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood: FYI: Seems like `linuxPackages.amdgpu-pro` is currently broken (with or without this PR; but maybe a fix already exists):
```
make: Entering directory '/nix/store/sm8j7mcdb0cp6b0ni5bhjqkvciy7hng8-linux-5.10.27-dev/lib/modules/5.10.27/build'
  CC [M]  /build/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/amdgpu_drv.o
In file included from /build/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/amd/amdgpu/../include/../backport/backport.h:6,
                 from <command-line>:
/build/amdgpu-pro-17.40-492261/root/usr/src/amdgpu-17.40-492261/include/kcl/kcl_drm.h:6:10: fatal error: drm/drmP.h: No such file or directory
    6 | #include <drm/drmP.h>
      |          ^~~~~~~~~~~~
compilation terminated.
```

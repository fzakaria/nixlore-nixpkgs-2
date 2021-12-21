From: "jbpratt" <jbpratt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation: implement kubevirt config
Date: Tue, 21 Dec 2021 11:53:57 +0000
Message-ID: <151482.c998717276@nixpkgs.nixlore.dev>
In-Reply-To: <151482@nixpkgs.nixlore.dev>
References: <151482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151482#issuecomment-998717276
X-GitHub-Login: jbpratt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[root@testvm:~]# nix-shell -p screenfetch --run screenfetch
these 19 paths will be fetched (47.36 MiB download, 216.34 MiB unpacked):
  /nix/store/315glp1si526x60nhhkbqmip4m7b25a7-gnumake-4.3
  /nix/store/4i653qmy6rs7r3m6zh60j0nwnnc5gi6k-bash-interactive-5.1-p12-dev
  /nix/store/62rlsrj6m6iisri1ii3yr46yi717pdhq-libXxf86dga-1.1.5
  /nix/store/6n1irxn8sxbj4fzb5hi5ynn5va5cp3md-bc-1.07.1
  /nix/store/78akj4lqrszlfaadf2a6753jhc3px20r-xdpyinfo-1.3.2
  /nix/store/alhk4bwig4mh1qqw0h7y6gkxa64kma84-glibc-2.33-56-dev
  /nix/store/g7y8adgr5fac89kzfx8ddm66253a3idn-pciutils-3.7.0
  /nix/store/gwrnzxvh1insvacavd5ghdd41lw0x0ql-screenFetch-3.9.1
  /nix/store/iyssx2arl8bc40pjimyfxyknj06swjdx-gcc-10.3.0
  /nix/store/l1gry0zzlk4si670vqzd630332rwmzrl-xprop-1.2.5
  /nix/store/lbxfixyw1yk099pjyaiy3xj5dl7kxm1g-binutils-2.35.2
  /nix/store/n4fsx765038cizdq0n4wmpnxcr99nndk-expand-response-params
  /nix/store/p4m67pwxri9lg35qql94v59m8qbkvi5s-libdmx-1.1.4
  /nix/store/pjba17qx8vh7dln8m5vnkqdbbjahvg9b-patchelf-0.13
  /nix/store/v7w0pspwq8r2b7k2sndxq3db843z7xm5-binutils-wrapper-2.35.2
  /nix/store/vafyy0lx82py8403bvkaki34i5bpin2n-linux-headers-5.14
  /nix/store/xcmlbsqabmckx42p8w18ri5zq8v2iiav-stdenv-linux
  /nix/store/xiq6j4jsyj351p8q3yw9cg1hdqp9m685-gcc-wrapper-10.3.0
  /nix/store/zyhq3221svixfdb810a8wbd2bin2h5bk-libXxf86misc-1.0.4
copying path '/nix/store/4i653qmy6rs7r3m6zh60j0nwnnc5gi6k-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6n1irxn8sxbj4fzb5hi5ynn5va5cp3md-bc-1.07.1' from 'https://cache.nixos.org'...
copying path '/nix/store/lbxfixyw1yk099pjyaiy3xj5dl7kxm1g-binutils-2.35.2' from 'https://cache.nixos.org'...
copying path '/nix/store/n4fsx765038cizdq0n4wmpnxcr99nndk-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/315glp1si526x60nhhkbqmip4m7b25a7-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/62rlsrj6m6iisri1ii3yr46yi717pdhq-libXxf86dga-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/zyhq3221svixfdb810a8wbd2bin2h5bk-libXxf86misc-1.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/p4m67pwxri9lg35qql94v59m8qbkvi5s-libdmx-1.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/vafyy0lx82py8403bvkaki34i5bpin2n-linux-headers-5.14' from 'https://cache.nixos.org'...
copying path '/nix/store/pjba17qx8vh7dln8m5vnkqdbbjahvg9b-patchelf-0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/alhk4bwig4mh1qqw0h7y6gkxa64kma84-glibc-2.33-56-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g7y8adgr5fac89kzfx8ddm66253a3idn-pciutils-3.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v7w0pspwq8r2b7k2sndxq3db843z7xm5-binutils-wrapper-2.35.2' from 'https://cache.nixos.org'...
copying path '/nix/store/iyssx2arl8bc40pjimyfxyknj06swjdx-gcc-10.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/78akj4lqrszlfaadf2a6753jhc3px20r-xdpyinfo-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/xiq6j4jsyj351p8q3yw9cg1hdqp9m685-gcc-wrapper-10.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/l1gry0zzlk4si670vqzd630332rwmzrl-xprop-1.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/xcmlbsqabmckx42p8w18ri5zq8v2iiav-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/gwrnzxvh1insvacavd5ghdd41lw0x0ql-screenFetch-3.9.1' from 'https://cache.nixos.org'...
          ::::.    ':::::     ::::'           root@testvm
          ':::::    ':::::.  ::::'            OS: NixOS 22.05pre339357.3e4c1337b93 (Quokka)
            :::::     '::::.:::::             Kernel: x86_64 Linux 5.10.87
      .......:::::..... ::::::::              Uptime: 3m
     ::::::::::::::::::. ::::::    ::::.      Packages: 606
    ::::::::::::::::::::: :::::.  .::::'      Shell: bash 5.1.12
           .....           ::::' :::::'       Disk: 2.3G / 3.5G (70%)
          :::::            '::' :::::'        CPU: AMD EPYC @ 3.8GHz
 ........:::::               ' :::::::::::.   GPU: Device 1234:1111 (rev 02)
:::::::::::::                 :::::::::::::   RAM: 302MiB / 3658MiB
 ::::::::::: ..              :::::
     .::::: .:::            :::::
    .:::::  :::::          '''''    .....
    :::::   ':::::.  ......:::::::::::::'
     :::     ::::::. ':::::::::::::::::'
            .:::::::: '::::::::::
           .::::''::::.     '::::.
          .::::'   ::::.     '::::.
         .::::      ::::      '::::.

[root@testvm:~]#
```

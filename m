From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_xanmod: bump stable and edge to latest version
Date: Fri, 01 Jul 2022 18:21:02 +0000
Message-ID: <179691.c1172603617@nixpkgs.nixlore.dev>
In-Reply-To: <179691@nixpkgs.nixlore.dev>
References: <179691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179691#issuecomment-1172603617
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Atemu I'm not sure what you're referring to. The commits for xanmod have different commit message formats. Perhaps you can spell out what you want.
> 
> ```
> ❯ git log -15 --oneline --grep xanmod --no-merges
> 5163a2ccf64 (HEAD -> xanmod, origin/xanmod) pkgs.linuxPackages_xanmod: bump stable to 5.15.51 and edge to 5.18.8
> 58b3f669315 linuxKernels.kernels.linux_xanmod: don't set `-Werror` by default
> 83171a1dba1 linuxKernels.kernels.linux_xanmod: apply patch from review
> d688ec7d80b linuxKernels.kernels.linux_xanmod: import helpers
> ecaaba491d4 linuxKernels.kernels.linux_xanmod: adjust config for 5.18
> 61b37a0a204 linuxKernel.kernels.linux_xanmod_latest: 5.17.8 -> 5.18.1
> 3fd61ac55ec linuxKernels.kernels.linux_xanmod: 5.15.40 -> 5.15.43
> 336ee6b108e xanmod-kernels: make myself a maintainer
> fe151054ff8 linux_xanmod_latest: 5.17.4 -> 5.17.8
> 3133e29fcef linux_xanmod: 5.15.35 -> 5.15.40
> 573127a0f20 linux_xanmod_latest: 5.17.2 -> 5.17.4
> 97164719dc1 linux_xanmod: 5.15.34 -> 5.15.35
> 62f67382393 linux_xanmod: 5.15.33 -> 5.15.34
> 7e318349811 linux_xanmod: 5.15.32 -> 5.15.33
> 77e6d15276e linux_xanmod_latest: 5.17.1 -> 5.17.2
> ```

Ideally the commits should be:

`linux_xanmod: 5.15.43 -> 5.15.51`
`linux_xanmod_latest: 5.18.1 -> 5.18.8`

with their respective changes.

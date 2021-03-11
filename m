From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipath-tools: fix the service path to multipathd
Date: Thu, 11 Mar 2021 16:25:28 +0000
Message-ID: <115960.c796862499@nixpkgs.nixlore.dev>
In-Reply-To: <115960@nixpkgs.nixlore.dev>
References: <115960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115960#issuecomment-796862499
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115960` at 94a291a5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- libvmi
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qubes-core-vchan-xen

  1 package built successfully:

- multipath-tools <https://gist.github.com/2531d52bb3e109c30082c0786a0922f2>

--------

Result of `nixpkgs-review pr 115960` at 94a291a5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages still failed to build (pre-existing failures on hydra):

- xen-light <https://gist.github.com/36fa005a30f706fb83c744ea676fa566> (xenPackages.xen-light ,xenPackages.xen_4_10-light ,xen_4_10-light)
- qubes-core-vchan-xen <https://gist.github.com/487138d7e56705721388e81cb7ad0622>
- qemu_xen <https://gist.github.com/208f30e5c14c8099ac14a527ff651c55> (qemu_xen_4_10)
- xen <https://gist.github.com/5f166df42cf8bea6f2c6345e13f787b6> (xenPackages.xen-vanilla ,xenPackages.xen_4_10-vanilla ,xen_4_10)
- qemu_xen-light <https://gist.github.com/2303abfecf2d68e86f4c7d8135eecdbb> (qemu_xen_4_10-light)
- libvmi <https://gist.github.com/5a0838f99da183acd9510275f5338054>
- xen-slim <https://gist.github.com/b4a3a258a1537136a925cd2c5228979d> (xenPackages.xen-slim ,xenPackages.xen_4_10-slim ,xen_4_10-slim)

  1 package built successfully:

- multipath-tools <https://gist.github.com/9040f79080a9bd814a8e26ec3fd87fc6>

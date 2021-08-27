From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libguestfs: 1.40.2 -> 1.44.1
Date: Fri, 27 Aug 2021 12:22:14 +0000
Message-ID: <135900.c907162474@nixpkgs.nixlore.dev>
In-Reply-To: <135900@nixpkgs.nixlore.dev>
References: <135900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135900#issuecomment-907162474
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libguestfs-with-appliance` build fails with:
```
[...]
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-alignment-scan-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.libguestfs-test-tool-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.guestmount-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-builder-repository-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-diff-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-sysprep-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-customize-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-sparsify-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-get-kernel-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-format-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-index-validate-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.guestfish-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-cat-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-tail-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-filesystems-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-ls-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-resize-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-inspector-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-log-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-builder-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-edit-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-make-fs-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-rescue-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.guestunmount-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-dib-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin/.virt-df-wrapped
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/lib/libguestfs.so.0.509.0
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/lib/ocaml/stublibs/dllmlguestfs.so
shrinking /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/lib/perl5/site_perl/5.34.0/x86_64-linux-thread-multi/auto/Sys/Guestfs/Guestfs.so
gzipping man pages under /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/share/man/
strip is /nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/lib  /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1/bin
patching script interpreter paths in /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1
checking for references to /build/ in /nix/store/pdkj1lx5kv3xvi8pwwc4krpnhq31m151-libguestfs-1.44.1...
running install tests
Formatting 'disk1.img', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=10737418240 lazy_refcounts=off refcount_bits=16
*stdin*:2: libguestfs: error: cannot find any suitable libguestfs supermin, fixed or old-style appliance on LIBGUESTFS_PATH (search path: /usr/local/lib/guestfs)
builder for '/nix/store/8wi7av0bym5gnp1qhchzppqx3idyrwxp-libguestfs-1.44.1.drv' failed with exit code 1
error: build of '/nix/store/8wi7av0bym5gnp1qhchzppqx3idyrwxp-libguestfs-1.44.1.drv' failed
```

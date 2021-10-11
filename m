From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable DEBUG_INFO_BTF by default
Date: Mon, 11 Oct 2021 20:28:42 +0000
Message-ID: <141284.c940418494@nixpkgs.nixlore.dev>
In-Reply-To: <141284@nixpkgs.nixlore.dev>
References: <141284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141284#issuecomment-940418494
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pre-btf
```
13K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/nix-support
76K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/src/zfs-2.1.0/include/linux
270K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/src/zfs-2.1.0/include/spl/sys
13K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/src/zfs-2.1.0/include/spl/rpc
291K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/src/zfs-2.1.0/include/spl
13K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/src/zfs-2.1.0/include/sys/zstd
35K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/src/zfs-2.1.0/include/sys/lua
18K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/src/zfs-2.1.0/include/sys/sysevent
13K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/src/zfs-2.1.0/include/sys/fm/fs
31K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/src/zfs-2.1.0/include/sys/fm
25K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/src/zfs-2.1.0/include/sys/fs
26K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/src/zfs-2.1.0/include/sys/crypto
1,1M	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/src/zfs-2.1.0/include/sys
1,5M	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/src/zfs-2.1.0/include
35K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/src/zfs-2.1.0/5.10.57
1,6M	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/src/zfs-2.1.0
11K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/src/spl-2.1.0
1,6M	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/src
885K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/lib/modules/5.10.57/extra/zfs
77K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/lib/modules/5.10.57/extra/lua
193K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/lib/modules/5.10.57/extra/zstd
33K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/lib/modules/5.10.57/extra/nvpair
109K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/lib/modules/5.10.57/extra/icp
13K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/lib/modules/5.10.57/extra/avl
37K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/lib/modules/5.10.57/extra/zcommon
41K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/lib/modules/5.10.57/extra/unicode
45K	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/lib/modules/5.10.57/extra/spl
1,5M	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/lib/modules/5.10.57/extra
1,5M	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/lib/modules/5.10.57
1,5M	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/lib/modules
1,5M	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57/lib
3,0M	/nix/store/giy9jijzi958j6qh3l2mly3z7ahyf2dj-zfs-kernel-2.1.0-5.10.57
3,0M	total
```

post-btf
```
11K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/src/spl-2.1.1
35K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/src/zfs-2.1.1/5.10.71
13K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/src/zfs-2.1.1/include/sys/fm/fs
31K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/src/zfs-2.1.1/include/sys/fm
13K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/src/zfs-2.1.1/include/sys/zstd
25K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/src/zfs-2.1.1/include/sys/fs
18K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/src/zfs-2.1.1/include/sys/sysevent
35K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/src/zfs-2.1.1/include/sys/lua
26K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/src/zfs-2.1.1/include/sys/crypto
1,1M	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/src/zfs-2.1.1/include/sys
13K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/src/zfs-2.1.1/include/spl/rpc
270K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/src/zfs-2.1.1/include/spl/sys
291K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/src/zfs-2.1.1/include/spl
76K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/src/zfs-2.1.1/include/linux
1,5M	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/src/zfs-2.1.1/include
1,6M	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/src/zfs-2.1.1
1,6M	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/src
529K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/lib/modules/5.10.71/extra/spl
325K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/lib/modules/5.10.71/extra/zcommon
129K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/lib/modules/5.10.71/extra/nvpair
1,3M	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/lib/modules/5.10.71/extra/zstd
9,4M	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/lib/modules/5.10.71/extra/zfs
409K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/lib/modules/5.10.71/extra/lua
37K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/lib/modules/5.10.71/extra/avl
1,2M	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/lib/modules/5.10.71/extra/icp
81K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/lib/modules/5.10.71/extra/unicode
14M	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/lib/modules/5.10.71/extra
14M	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/lib/modules/5.10.71
14M	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/lib/modules
14M	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/lib
13K	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71/nix-support
15M	/nix/store/c0fxk7s08n5lmyxqgq0q722pvvyw55sb-zfs-kernel-2.1.1-5.10.71
15M	total
```

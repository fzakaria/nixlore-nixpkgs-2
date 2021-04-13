From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add PeerTube package (v3.1.0), without module
Date: Tue, 13 Apr 2021 14:22:13 +0000
Message-ID: <119319.c818776424@nixpkgs.nixlore.dev>
In-Reply-To: <119319@nixpkgs.nixlore.dev>
References: <119319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119319#issuecomment-818776424
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have this there:
```
build-sandbox-paths = /bin/sh=/nix/store/ily14d68xl11cnbbkf9svwnzwsrrnzah-bash-4.4-p23/bin/bash /usr/bin/bash=/nix/store/ily14d68xl11cnbbkf9svwnzwsrrnzah-bash-4.4-p23/bin/bash /usr/bin/bzip2=/nix/store/mymkz6qhf46j6j7nanilyd15cgj5p9br-bzip2-1.0.6.0.1-bin/bin/bzip2 /usr/bin/env=/nix/store/8h3bgs39dhwkbyb8ii1fbb6zrcp4kd1p-coreutils-8.31/bin/coreutils /usr/bin/gzip=/nix/store/rvybssv5lxm6rfdbqmkiapv91hrl5cmx-gzip-1.10/bin/gzip /usr/bin/mkdir=/nix/store/8h3bgs39dhwkbyb8ii1fbb6zrcp4kd1p-coreutils-8.31/bin/coreutils /usr/bin/mv=/nix/store/8h3bgs39dhwkbyb8ii1fbb6zrcp4kd1p-coreutils-8.31/bin/coreutils /usr/bin/tar=/nix/store/znsa81k72j5aaclg1crv5575n4w726fc-gnutar-1.32/bin/tar /usr/bin/tr=/nix/store/8h3bgs39dhwkbyb8ii1fbb6zrcp4kd1p-coreutils-8.31/bin/coreutils /usr/bin/xz=/nix/store/ch63h3ysgnsyjgw0inqplfh5af2bqhxb-xz-5.2.4-bin/bin/xz
```

From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbsd.sys: fix build
Date: Sun, 18 Apr 2021 13:01:01 +0000
Message-ID: <119793.c821988235@nixpkgs.nixlore.dev>
In-Reply-To: <119793@nixpkgs.nixlore.dev>
References: <119793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119793#issuecomment-821988235
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Native compilation on x86_64-linux fails:
```
In file included from /nix/store/m82xc9v1h6p06vhvva2gbl69mjsdvddm-glibc-2.32-40-dev/include/features.h:489,
                 from /nix/store/g9iwhx99jvwv3mh9fr5l7jv1ad4qpnha-compat-netbsd-8.0/include/compat_defs.h:27,
                 from /nix/store/g9iwhx99jvwv3mh9fr5l7jv1ad4qpnha-compat-netbsd-8.0/include/nbtool_config.h:875,
                 from <command-line>:
/nix/store/m82xc9v1h6p06vhvva2gbl69mjsdvddm-glibc-2.32-40-dev/include/gnu/stubs.h:7:11: fatal error: gnu/stubs-32.h: No such file or directory
    7 | # include <gnu/stubs-32.h>
      |           ^~~~~~~~~~~~~~~~
compilation terminated.
*** [mbr.o] Error code 1
```

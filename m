From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Tue, 03 Jan 2023 14:39:31 +0000
Message-ID: <201562.c1369843251@nixpkgs.nixlore.dev>
In-Reply-To: <201562@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#issuecomment-1369843251
X-GitHub-Login: jdbaldry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO:
- [x] [Fix type.attrs](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054988332): Not implemented because `types` is not in scope.
- [x] [Use systemd for log directory](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054988596): 69d6c90dde6
- [x] [Consider using tmpfiles.d](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1055007080)
- [x] [Use systemd for state directory](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054988741): 69d6c90dde6
- [x] [Use systemd for pidfile](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054988872): 69d6c90dde6
- [x] [Consider changing default pidfile path](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054988945): 69d6c90dde6
- [x] [Consider changing default database path](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1055007015): 69d6c90dde6
- [x] [Fix systemd service KillMode](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054989168): c29b9d8dc15
- [x] [Remove declaration of systemd defaults](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054989437): c29b9d8dc15
- [x] [Consider inlining flags.nix](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054989834)
- [ ] [Review package architecture support](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054990317)
- [x] [Consider user access to flags.conf](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054990774)
- [ ] ~~Use NixOS packages for software dependencies~~
    - [ ] [OpenSSL 1.1.1](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054991659)
    - [ ] augeas
    - [ ] aws-sdk-cpp
    - [ ] boost
    - [ ] bzip2
    - [ ] dbus
    - [ ] ebpfpub
    - [ ] expat
    - [ ] gflags
    - [ ] glog
    - [ ] googletest
    - [ ] libarchive
    - [ ] libaudit
    - [ ] libcap
    - [ ] libcryptsetup
    - [ ] libdevmapper
    - [ ] libdpkg
    - [ ] libgcrypt
    - [ ] libgpg-error
    - [ ] libiptables
    - [ ] libmagic
    - [ ] librdkafka
    - [ ] librpm
    - [ ] libudev
    - [ ] libxml2
    - [ ] linenoise-ng
    - [ ] lzma
    - [ ] modules
    - [ ] popt
    - [ ] rapidjson
    - [ ] rocksdb
    - [ ] sleuthkit
    - [ ] sqlite
    - [ ] thrift
    - [ ] util-linux
    - [ ] yara
    - [ ] zlib
    - [ ] zstd
- [ ] ~~[Remove need to patch osqueryd ELF using propagatedBuildInputs](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054992238)~~
- [x] [Be explicit about NixOS package dependencies and include them in the function signature](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054993083): 34293eb1413
- [x] [Change package documentation to target 23.05](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1055006694): 62dd3c3
- [x] Clean up style
    - [x] [Remove `with builtins;`](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1055006795): 34293eb1413
    - [x] [Remove `with pkgs;`](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1055010271): 34293eb1413
- [x] [Split description into longDescription](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1055008500): 7a21e9541ee
- [x] [Apply absolute packaging fixes post patch](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1055008715): b2987c665c4
- [x] Remove less valuable comments: e90fa91baa0
    - [x] [Confusing quote](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1055008969): e90fa91baa0
    - [x] [Reference to Makefile usage of dependency](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1055009047): e90fa91baa0
- [ ] ~~[Use clangStdenv](https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1055010347)~~

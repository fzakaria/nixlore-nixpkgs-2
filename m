From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootstrap-tools: disable iconv for the `hello` test
Date: Tue, 08 Feb 2022 00:06:03 +0000
Message-ID: <158517.c1032070274@nixpkgs.nixlore.dev>
In-Reply-To: <158517@nixpkgs.nixlore.dev>
References: <158517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158517#issuecomment-1032070274
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You merged a broken commit.

On `aarch64-darwin`:
```
Unpacking the bootstrap tools...
610082 blocks
Patching the tools...
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/[
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/ar
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/as
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/b2sum
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/base32
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/base64
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/basename
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/basenc
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/bash
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/bzip2
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/cat
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/chcon
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/chgrp
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/chmod
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/chown
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/chroot
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/cksum
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clang-11
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clang-apply-replacements
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clang-change-namespace
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clang-check
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clang-doc
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clang-extdef-mapping
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clang-format
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clang-include-fixer
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clang-move
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clang-offload-bundler
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clang-offload-wrapper
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clang-query
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clang-refactor
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clang-rename
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clang-reorder-fields
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clang-scan-deps
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clang-tidy
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/clangd
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/cmp
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/codesign
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/codesign_allocate
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/comm
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/cp
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/csplit
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/curl
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/cut
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/date
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/dd
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/df
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/diff
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/diff3
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/dircolors
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/dirname
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/du
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/echo
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/env
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/expand
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/expr
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/false
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/find
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/fmt
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/fold
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/gawk
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/grep
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/groups
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/gzip
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/head
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/hostid
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/id
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/install
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/install_name_tool
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/join
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68711 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/kill
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68713 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/ld
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68714 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/link
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68715 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/lipo
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68716 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/ln
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68717 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/logname
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68718 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/ls
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68719 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/make
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68720 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/md5sum
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68721 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/mkdir
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68722 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/mkfifo
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68723 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/mknod
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68724 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/mktemp
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68725 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/mv
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68726 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/nice
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68727 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/nl
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68728 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/nm
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68729 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/nohup
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68730 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/nproc
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68731 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/numfmt
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68732 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/od
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68733 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/otool
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68734 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/paste
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68735 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/patch
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68736 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/pbzx
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68737 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/pr
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68738 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/printenv
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68739 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/printf
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68740 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/ptx
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68741 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/pwd
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68742 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/ranlib
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68743 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/readlink
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68744 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/realpath
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68745 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/rewrite-tbd
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68746 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/rm
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68747 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/rmdir
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68748 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/sdiff
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68749 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/sed
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68750 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/seq
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68751 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/sigtool
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68752 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/sleep
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68753 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/sort
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68754 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/split
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68755 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/stat
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68756 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/stdbuf
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68757 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/strip
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68758 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/stty
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68759 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/sum
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68760 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/sync
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68761 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/tac
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68762 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/tail
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68763 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/tar
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68764 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/tee
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68765 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/test
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68766 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/timeout
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68767 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/touch
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68768 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/tr
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68769 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/true
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68770 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/truncate
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68771 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/tsort
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68772 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/tty
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68773 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/uname
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68774 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/unexpand
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68775 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/uniq
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68776 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/unlink
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68777 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/uptime
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68778 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/wc
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68779 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/xargs
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68780 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/xz
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68781 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/yes
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 68782 Killed: 9               install_name_tool -add_rpath $out/lib $i
Patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/lib/libLLVM.dylib
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1348: 68789 Killed: 9               install_name_tool -id "$(dirname $i)/$(basename $id)" $i
```

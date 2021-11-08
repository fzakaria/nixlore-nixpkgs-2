From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luajit_2_0: 2.0.5-2021-07-27 -> 2.0.5-2021-10-02, luajit_2_1: 2.1.0-2021-08-12 -> 2.1.0-2021-10-27
Date: Mon, 08 Nov 2021 18:42:11 +0000
Message-ID: <144966.c963461988@nixpkgs.nixlore.dev>
In-Reply-To: <144966@nixpkgs.nixlore.dev>
References: <144966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144966#issuecomment-963461988
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 144966` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.bcc
- linuxKernel.packages.linux_4_4.bcc
- linuxKernel.packages.linux_4_9.bcc
- linuxKernel.packages.linux_testing_bcachefs.bcc
- linuxKernel.packages.linux_testing_bcachefs.oci-seccomp-bpf-hook
- linuxKernel.packages.linux_xanmod.bcc
- linuxKernel.packages.linux_xanmod.oci-seccomp-bpf-hook
- linuxPackages_hardkernel_latest.bcc
- linuxPackages_testing_bcachefs.bcc
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook
- linuxPackages_xanmod.bcc
- linuxPackages_xanmod.oci-seccomp-bpf-hook
- love_0_9
- luajitPackages.digestif
- luajitPackages.luaffi
- obs-studio-plugins.obs-ndi

  3 packages failed to build:

- linuxPackages_hardened.bcc (linuxPackages_5_10_hardened.bcc)
- linuxPackages_hardened.oci-seccomp-bpf-hook (linuxPackages_5_10_hardened.oci-seccomp-bpf-hook)
- wrk2

  160 packages built:

- _90secondportraits
- arcan.arcan
- arcan.xarcan
- cgit
- enlightenment.econnman
- enlightenment.efl
- enlightenment.enlightenment
- enlightenment.ephoto
- enlightenment.evisum
- enlightenment.rage
- enlightenment.terminology
- gegl
- gimp (gimpPlugins.gimp)
- gimpPlugins.gimplensfun
- gimpPlugins.gmic (glimpsePlugins.gmic)
- glimpse (glimpsePlugins.gimp)
- glimpsePlugins.gimplensfun
- gnome-photos (gnome.gnome-photos)
- gnvim
- knot-resolver
- linuxKernel.packages.linux_4_14.bcc
- linuxPackages_4_14_hardened.bcc (linuxKernel.packages.linux_4_14_hardened.bcc)
- linuxKernel.packages.linux_4_19.bcc
- linuxPackages_4_19_hardened.bcc (linuxKernel.packages.linux_4_19_hardened.bcc)
- linuxPackages.bcc (linuxKernel.packages.linux_5_10.bcc)
- linuxPackages.oci-seccomp-bpf-hook (linuxKernel.packages.linux_5_10.oci-seccomp-bpf-hook)
- linuxKernel.packages.linux_5_14.bcc
- linuxKernel.packages.linux_5_14.oci-seccomp-bpf-hook
- linuxPackages_5_14_hardened.bcc (linuxKernel.packages.linux_5_14_hardened.bcc)
- linuxPackages_5_14_hardened.oci-seccomp-bpf-hook (linuxKernel.packages.linux_5_14_hardened.oci-seccomp-bpf-hook)
- linuxPackages_latest.bcc (linuxKernel.packages.linux_5_15.bcc)
- linuxPackages_latest.oci-seccomp-bpf-hook (linuxKernel.packages.linux_5_15.oci-seccomp-bpf-hook)
- linuxKernel.packages.linux_5_4.bcc
- linuxKernel.packages.linux_5_4.oci-seccomp-bpf-hook
- linuxPackages_5_4_hardened.bcc (linuxKernel.packages.linux_5_4_hardened.bcc)
- linuxPackages_5_4_hardened.oci-seccomp-bpf-hook (linuxKernel.packages.linux_5_4_hardened.oci-seccomp-bpf-hook)
- linuxPackages_latest-libre.bcc (linuxKernel.packages.linux_latest_libre.bcc)
- linuxPackages_latest-libre.oci-seccomp-bpf-hook (linuxKernel.packages.linux_latest_libre.oci-seccomp-bpf-hook)
- linuxPackages-libre.bcc (linuxKernel.packages.linux_libre.bcc)
- linuxPackages-libre.oci-seccomp-bpf-hook (linuxKernel.packages.linux_libre.oci-seccomp-bpf-hook)
- linuxPackages_lqx.bcc (linuxKernel.packages.linux_lqx.bcc)
- linuxPackages_lqx.oci-seccomp-bpf-hook (linuxKernel.packages.linux_lqx.oci-seccomp-bpf-hook)
- linuxPackages_zen.bcc (linuxKernel.packages.linux_zen.bcc)
- linuxPackages_zen.oci-seccomp-bpf-hook (linuxKernel.packages.linux_zen.oci-seccomp-bpf-hook)
- love (love_0_10)
- love_11
- luabind_luajit
- luajit (luajitPackages.lua ,luajit_2_1)
- luajitPackages.alt-getopt
- luajitPackages.argparse
- luajitPackages.basexx
- luajitPackages.binaryheap
- luajitPackages.bit32
- luajitPackages.busted
- luajitPackages.cassowary
- luajitPackages.cjson (luajitPackages.lua-cjson)
- luajitPackages.compat53
- luajitPackages.cosmo
- luajitPackages.coxpcall
- luajitPackages.cqueues
- luajitPackages.cyrussasl
- luajitPackages.dkjson
- luajitPackages.fifo
- luajitPackages.gitsigns-nvim
- luajitPackages.http
- luajitPackages.inspect
- luajitPackages.ldbus
- luajitPackages.ldoc
- luajitPackages.lgi
- luajitPackages.linenoise
- luajitPackages.ljsyscall
- luajitPackages.lpeg
- luajitPackages.lpeg_patterns
- luajitPackages.lpeglabel
- luajitPackages.lpty
- luajitPackages.lrexlib-gnu
- luajitPackages.lrexlib-pcre
- luajitPackages.lrexlib-posix
- luajitPackages.lua-cmsgpack
- luajitPackages.lua-iconv
- luajitPackages.lua-lsp
- luajitPackages.lua-messagepack
- luajitPackages.lua-resty-http
- luajitPackages.lua-resty-jwt
- luajitPackages.lua-resty-openidc
- luajitPackages.lua-resty-openssl
- luajitPackages.lua-resty-session
- luajitPackages.lua-term
- luajitPackages.lua-toml
- luajitPackages.lua-yajl
- luajitPackages.lua-zlib
- luajitPackages.lua_cliargs
- luajitPackages.luabitop
- luajitPackages.luacheck
- luajitPackages.luacov
- luajitPackages.luadbi
- luajitPackages.luadbi-mysql
- luajitPackages.luadbi-postgresql
- luajitPackages.luadbi-sqlite3
- luajitPackages.luaepnf
- luajitPackages.luaevent
- luajitPackages.luaexpat
- luajitPackages.luafilesystem
- luajitPackages.lualogging
- luajitPackages.luaossl
- luajitPackages.luaposix
- luajitPackages.luarepl
- luajitPackages.luarocks
- luajitPackages.luarocks-3_7
- luajitPackages.luasec
- luajitPackages.luasocket
- luajitPackages.luasql-sqlite3
- luajitPackages.luassert
- luajitPackages.luasystem
- luajitPackages.luautf8
- luajitPackages.luazip
- luajitPackages.luuid
- luajitPackages.luv
- luajitPackages.luxio
- luajitPackages.lyaml
- luajitPackages.markdown
- luajitPackages.mediator_lua
- luajitPackages.moonscript
- luajitPackages.mpack
- luajitPackages.nvim-client
- luajitPackages.penlight
- luajitPackages.plenary-nvim
- luajitPackages.rapidjson
- luajitPackages.readline
- luajitPackages.say
- luajitPackages.std-_debug
- luajitPackages.std-normalize
- luajitPackages.stdlib
- luajitPackages.vicious
- luajitPackages.vstruct
- luakit
- mari0
- minetest (minetestclient_5)
- minetestclient_4
- minetestserver_4
- minetestserver_5
- mrrescue
- neovim-qt
- neovim-qt-unwrapped
- neovim-remote
- neovim-unwrapped
- ntopng
- nvimpager
- obs-studio
- orthorobot
- pdns-recursor
- python38Packages.pythonefl
- python39Packages.pythonefl
- sienna
- snort
- solarus
- solarus-quest-editor
- suricata
- valhalla
- wrk

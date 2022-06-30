From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fmt_8: 8.0.1 -> 8.1.1
Date: Thu, 30 Jun 2022 21:03:10 +0000
Message-ID: <179584.c1171673480@nixpkgs.nixlore.dev>
In-Reply-To: <179584@nixpkgs.nixlore.dev>
References: <179584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179584#issuecomment-1171673480
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/jgq730pr61g7fajgakwjfgsj5qd0mpib-pc-ble-driver-4.1.4.drv' failed with exit code 2;
       last 10 log lines:
       >       |                               ^~~~~~~~~
       > /build/source/src/common/transport/uart_transport.cpp:318:31: error: 'sleep_for' is not a member of 'std::this_thread'
       >   318 |             std::this_thread::sleep_for(DELAY_BEFORE_READ_WRITE);
       >       |                               ^~~~~~~~~
       > make[1]: *** [CMakeFiles/Makefile2:397: CMakeFiles/nrf_ble_driver_obj_sd_api_v6.dir/all] Error 2
       > make[1]: *** [CMakeFiles/Makefile2:241: CMakeFiles/nrf_ble_driver_obj_sd_api_v3.dir/all] Error 2
       > make[2]: *** [CMakeFiles/nrf_ble_driver_obj_sd_api_v2.dir/build.make:1868: CMakeFiles/nrf_ble_driver_obj_sd_api_v2.dir/src/common/transport/uart_transport.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:163: CMakeFiles/nrf_ble_driver_obj_sd_api_v2.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/jgq730pr61g7fajgakwjfgsj5qd0mpib-pc-ble-driver-4.1.4.drv'.
error: 1 dependencies of derivation '/nix/store/f37cf724ngz31mvngj0absvbfsvi8gch-python3.9-pc-ble-driver-py-0.16.3.drv' failed to build
error: builder for '/nix/store/m2jyrdd6kwcna2kvshnnds63frx61398-nanodbc-2.13.0.drv' failed with exit code 2;
       last 10 log lines:
       > make[2]: *** Waiting for unfinished jobs....
       > 2 errors generated.
       > make[2]: *** [test/CMakeFiles/mysql_tests.dir/build.make:76: test/CMakeFiles/mysql_tests.dir/main.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:624: test/CMakeFiles/vertica_tests.dir/all] Error 2
       > make[1]: *** [CMakeFiles/Makefile2:468: test/CMakeFiles/postgresql_tests.dir/all] Error 2
       > make[1]: *** [CMakeFiles/Makefile2:390: test/CMakeFiles/mysql_tests.dir/all] Error 2
       > make[1]: *** [CMakeFiles/Makefile2:546: test/CMakeFiles/sqlite_tests.dir/all] Error 2
       > make[1]: *** [CMakeFiles/Makefile2:312: test/CMakeFiles/mssql_tests.dir/all] Error 2
       > make: *** [Makefile:146: all] Error 2
       For full logs, run 'nix log /nix/store/m2jyrdd6kwcna2kvshnnds63frx61398-nanodbc-2.13.0.drv'.
error: 1 dependencies of derivation '/nix/store/771jyc47wvcar1l3lg40f6n69rbyyjx7-irods-4.2.11.drv' failed to build
error: 2 dependencies of derivation '/nix/store/akinfswbr63fgx6jnclp3cdbqb34jhk8-irods-icommands-4.2.11.drv' failed to build
error: builder for '/nix/store/1pik0gq5hqy2s6ijqmvks9wawjapbph4-hal-hardware-analyzer-3.3.0.drv' failed with exit code 1;
       last 10 log lines:
       > [131/722] Building CXX object plugins/vhdl_parser/CMakeFiles/vhdl_parser.dir/src/vhdl_parser.cpp.o
       > /build/source/plugins/vhdl_parser/src/vhdl_parser.cpp: In member function 'bool hal::VHDLParser::construct_netlist(hal::VHDLEntity&)':
       > /build/source/plugins/vhdl_parser/src/vhdl_parser.cpp:1290:37: warning: loop variable 'it' creates a copy from type 'const std::pair<const std::tuple<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::tuple<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > >' [-Wrange-loop-construct]
       >  1290 |                     for (const auto it : slave_net->get_data_map())
       >       |                                     ^~
       > /build/source/plugins/vhdl_parser/src/vhdl_parser.cpp:1290:37: note: use reference type to prevent copying
       >  1290 |                     for (const auto it : slave_net->get_data_map())
       >       |                                     ^~
       >       |                                     &
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/1pik0gq5hqy2s6ijqmvks9wawjapbph4-hal-hardware-analyzer-3.3.0.drv'.
error: builder for '/nix/store/mgg736l4nip46cclq74fdvhy19y52i69-openroad-2.0.drv' failed with exit code 2;
       last 10 log lines:
       > [ 85%] Linking CXX static library psm.a
       > cd /build/source/build/src/psm/src && /nix/store/glq7agqbd4fg6lmc2pwh75malh1bvdbw-cmake-3.22.3/bin/cmake -P CMakeFiles/psm.dir/cmake_clean_target.cmake
       > cd /build/source/build/src/psm/src && /nix/store/glq7agqbd4fg6lmc2pwh75malh1bvdbw-cmake-3.22.3/bin/cmake -E cmake_link_script CMakeFiles/psm.dir/link.txt --verbose=1
       > /nix/store/9izhv7bayzj8sr7m5n7c4qw1qk2fhq9s-binutils-2.38/bin/ar qc psm.a CMakeFiles/psm.dir/CMakeFiles/psm.dir/pdnsimTCL_wrap.cxx.o CMakeFiles/psm.dir/psm-tclInitVar.cc.o CMakeFiles/psm.dir/node.cpp.o CMakeFiles/psm.dir/gmat.cpp.o CMakeFiles/psm.dir/ir_solver.cpp.o CMakeFiles/psm.dir/get_power.cpp.o CMakeFiles/psm.dir/get_voltage.cpp.o CMakeFiles/psm.dir/pdnsim.cpp.o CMakeFiles/psm.dir/MakePDNSim.cpp.o
       > /nix/store/9izhv7bayzj8sr7m5n7c4qw1qk2fhq9s-binutils-2.38/bin/ranlib psm.a
       > cd /build/source/src/psm && /build/source/etc/find_messages.py > /build/source/src/psm/src/../messages.txt
       > make[2]: Leaving directory '/build/source/build'
       > [ 85%] Built target psm
       > make[1]: Leaving directory '/build/source/build'
       > make: *** [Makefile:139: all] Error 2
       For full logs, run 'nix log /nix/store/mgg736l4nip46cclq74fdvhy19y52i69-openroad-2.0.drv'.
error: 6 dependencies of derivation '/nix/store/k7sygkclizhbf2fns6jfhgn85v1yim1f-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ygx61hsab0nyd0n5y7a8n5hi9q5xyw8n-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/179584

3 packages marked as broken and skipped:
libsForQt512.plasma-vault libsForQt514.plasma-vault lizardfs

6 packages failed to build:
hal-hardware-analyzer irods irods-icommands openroad pc-ble-driver python39Packages.pc-ble-driver-py
```
Result of `nixpkgs-review pr 179584` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- libsForQt512.plasma-vault
- libsForQt514.plasma-vault
- lizardfs

  6 packages failed to build:

- hal-hardware-analyzer
- irods
- irods-icommands
- openroad
- pc-ble-driver
- python39Packages.pc-ble-driver-py

  68 packages built:

- ananicy-cpp
- bear
- bottles
- cherrytree
- coeurl
- contour
- cryfs
- easyeffects
- far2l
- fmt_8
- folly
- furnace
- gerbera
- gnss-sdr
- gnuradio
- gnuradioMinimal (gnuradio3_9Minimal)
- gnuradioPackages.gnuradio (gnuradio3_9Packages.gnuradio)
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- kodiPackages.libretro-genplus
- kodiPackages.libretro-mgba
- kodiPackages.libretro-snes9x
- kodiPackages.netflix
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-sftp
- libsForQt5.plasma-vault (libsForQt515.plasma-vault ,plasma5Packages.plasma-vault)
- mangohud
- mariadb_107
- mariadb_108
- micromamba
- mtxclient
- nheko
- python310Packages.qiskit
- python310Packages.qiskit-aer
- python310Packages.qiskit-finance
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ignis
- python310Packages.qiskit-nature
- python310Packages.qiskit-optimization
- python310Packages.vowpalwabbit
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-finance
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-nature
- python39Packages.qiskit-optimization
- python39Packages.vowpalwabbit
- spdlog (spdlog_1)
- vowpal-wabbit
- waybar
- wdt
- yuzu-ea
- yuzu-mainline

the openroad failure is new @trepetti

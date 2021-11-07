From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nrfutil: 6.1 -> 6.1.3
Date: Sun, 07 Nov 2021 21:00:20 +0000
Message-ID: <142657.c962679841@nixpkgs.nixlore.dev>
In-Reply-To: <142657@nixpkgs.nixlore.dev>
References: <142657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142657#issuecomment-962679841
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests are broken on master 
```
nrfutil> Sourcing python-remove-tests-dir-hook
nrfutil> Sourcing python-catch-conflicts-hook.sh
nrfutil> Sourcing python-remove-bin-bytecode-hook.sh
nrfutil> Sourcing setuptools-build-hook
nrfutil> Using setuptoolsBuildPhase
nrfutil> Using setuptoolsShellHook
nrfutil> Sourcing pip-install-hook
nrfutil> Using pipInstallPhase
nrfutil> Sourcing python-imports-check-hook.sh
nrfutil> Using pythonImportsCheckPhase
nrfutil> Sourcing python-namespaces-hook
nrfutil> Sourcing setuptools-check-hook
nrfutil> Using setuptoolsCheckPhase
nrfutil> unpacking sources
nrfutil> unpacking source archive /nix/store/djbzwybgx2dv18qsy0ilxry42j6srnd6-source
nrfutil> source root is source
nrfutil> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_cli.py
nrfutil> patching sources
nrfutil> configuring
nrfutil> no configure script, doing nothing
nrfutil> building
nrfutil> Executing setuptoolsBuildPhase
nrfutil> /nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/lib/python3.9/distutils/dist.py:274: UserWarning: Unknown distribution option: 'zipfile'
nrfutil>   warnings.warn(msg)
nrfutil> /nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/lib/python3.9/distutils/dist.py:274: UserWarning: Unknown distribution option: 'console'
nrfutil>   warnings.warn(msg)
nrfutil> running bdist_wheel
nrfutil> running build
nrfutil> running build_py
nrfutil> creating build
nrfutil> creating build/lib
nrfutil> creating build/lib/nordicsemi
nrfutil> copying nordicsemi/version.py -> build/lib/nordicsemi
nrfutil> copying nordicsemi/__main__.py -> build/lib/nordicsemi
nrfutil> copying nordicsemi/__init__.py -> build/lib/nordicsemi
nrfutil> creating build/lib/nordicsemi/zigbee
nrfutil> copying nordicsemi/zigbee/prod_config.py -> build/lib/nordicsemi/zigbee
nrfutil> copying nordicsemi/zigbee/ota_flasher.py -> build/lib/nordicsemi/zigbee
nrfutil> copying nordicsemi/zigbee/ota_file.py -> build/lib/nordicsemi/zigbee
nrfutil> copying nordicsemi/zigbee/__init__.py -> build/lib/nordicsemi/zigbee
nrfutil> creating build/lib/nordicsemi/utility
nrfutil> copying nordicsemi/utility/target_registry.py -> build/lib/nordicsemi/utility
nrfutil> copying nordicsemi/utility/__init__.py -> build/lib/nordicsemi/utility
nrfutil> creating build/lib/nordicsemi/thread
nrfutil> copying nordicsemi/thread/tncp.py -> build/lib/nordicsemi/thread
nrfutil> copying nordicsemi/thread/ncp_flasher.py -> build/lib/nordicsemi/thread
nrfutil> copying nordicsemi/thread/dfu_thread.py -> build/lib/nordicsemi/thread
nrfutil> copying nordicsemi/thread/dfu_server.py -> build/lib/nordicsemi/thread
nrfutil> copying nordicsemi/thread/__init__.py -> build/lib/nordicsemi/thread
nrfutil> creating build/lib/nordicsemi/lister
nrfutil> copying nordicsemi/lister/lister_backend.py -> build/lib/nordicsemi/lister
nrfutil> copying nordicsemi/lister/enumerated_device.py -> build/lib/nordicsemi/lister
nrfutil> copying nordicsemi/lister/device_lister.py -> build/lib/nordicsemi/lister
nrfutil> copying nordicsemi/lister/__init__.py -> build/lib/nordicsemi/lister
nrfutil> creating build/lib/nordicsemi/dfu
nrfutil> copying nordicsemi/dfu/signing.py -> build/lib/nordicsemi/dfu
nrfutil> copying nordicsemi/dfu/package.py -> build/lib/nordicsemi/dfu
nrfutil> copying nordicsemi/dfu/nrfhex.py -> build/lib/nordicsemi/dfu
nrfutil> copying nordicsemi/dfu/model.py -> build/lib/nordicsemi/dfu
nrfutil> copying nordicsemi/dfu/manifest.py -> build/lib/nordicsemi/dfu
nrfutil> copying nordicsemi/dfu/init_packet_pb.py -> build/lib/nordicsemi/dfu
nrfutil> copying nordicsemi/dfu/dfu_trigger.py -> build/lib/nordicsemi/dfu
nrfutil> copying nordicsemi/dfu/dfu_transport_serial.py -> build/lib/nordicsemi/dfu
nrfutil> copying nordicsemi/dfu/dfu_transport_ble.py -> build/lib/nordicsemi/dfu
nrfutil> copying nordicsemi/dfu/dfu_transport_ant.py -> build/lib/nordicsemi/dfu
nrfutil> copying nordicsemi/dfu/dfu_transport.py -> build/lib/nordicsemi/dfu
nrfutil> copying nordicsemi/dfu/dfu_cc_pb2.py -> build/lib/nordicsemi/dfu
nrfutil> copying nordicsemi/dfu/dfu.py -> build/lib/nordicsemi/dfu
nrfutil> copying nordicsemi/dfu/crc16.py -> build/lib/nordicsemi/dfu
nrfutil> copying nordicsemi/dfu/bl_dfu_sett.py -> build/lib/nordicsemi/dfu
nrfutil> copying nordicsemi/dfu/__init__.py -> build/lib/nordicsemi/dfu
nrfutil> creating build/lib/nordicsemi/zigbee/tests
nrfutil> copying nordicsemi/zigbee/tests/test_prod_config.py -> build/lib/nordicsemi/zigbee/tests
nrfutil> copying nordicsemi/zigbee/tests/__init__.py -> build/lib/nordicsemi/zigbee/tests
nrfutil> creating build/lib/nordicsemi/utility/tests
nrfutil> copying nordicsemi/utility/tests/test_target_registry.py -> build/lib/nordicsemi/utility/tests
nrfutil> copying nordicsemi/utility/tests/__init__.py -> build/lib/nordicsemi/utility/tests
nrfutil> creating build/lib/nordicsemi/lister/windows
nrfutil> copying nordicsemi/lister/windows/structures.py -> build/lib/nordicsemi/lister/windows
nrfutil> copying nordicsemi/lister/windows/lister_win32.py -> build/lib/nordicsemi/lister/windows
nrfutil> copying nordicsemi/lister/windows/constants.py -> build/lib/nordicsemi/lister/windows
nrfutil> copying nordicsemi/lister/windows/__init__.py -> build/lib/nordicsemi/lister/windows
nrfutil> creating build/lib/nordicsemi/lister/unix
nrfutil> copying nordicsemi/lister/unix/unix_lister.py -> build/lib/nordicsemi/lister/unix
nrfutil> copying nordicsemi/lister/unix/__init__.py -> build/lib/nordicsemi/lister/unix
nrfutil> creating build/lib/nordicsemi/dfu/tests
nrfutil> copying nordicsemi/dfu/tests/test_signing.py -> build/lib/nordicsemi/dfu/tests
nrfutil> copying nordicsemi/dfu/tests/test_package.py -> build/lib/nordicsemi/dfu/tests
nrfutil> copying nordicsemi/dfu/tests/test_nrfhex.py -> build/lib/nordicsemi/dfu/tests
nrfutil> copying nordicsemi/dfu/tests/test_manifest.py -> build/lib/nordicsemi/dfu/tests
nrfutil> copying nordicsemi/dfu/tests/test_init_packet_pb.py -> build/lib/nordicsemi/dfu/tests
nrfutil> copying nordicsemi/dfu/tests/test_bl_dfu_sett.py -> build/lib/nordicsemi/dfu/tests
nrfutil> copying nordicsemi/dfu/tests/__init__.py -> build/lib/nordicsemi/dfu/tests
nrfutil> copying nordicsemi/../requirements.txt -> build/lib/nordicsemi/..
nrfutil> creating build/lib/nordicsemi/thread/hex
nrfutil> copying nordicsemi/thread/hex/ncp.hex -> build/lib/nordicsemi/thread/hex
nrfutil> creating build/lib/nordicsemi/zigbee/hex
nrfutil> copying nordicsemi/zigbee/hex/ota.hex -> build/lib/nordicsemi/zigbee/hex
nrfutil> creating build/lib/libusb
nrfutil> creating build/lib/libusb/x86
nrfutil> copying nordicsemi/../libusb/x86/libusb-1.0.dll -> build/lib/nordicsemi/../libusb/x86
nrfutil> creating build/lib/libusb/x64
nrfutil> copying nordicsemi/../libusb/x64/libusb-1.0.dll -> build/lib/nordicsemi/../libusb/x64
nrfutil> copying nordicsemi/../libusb/x64/libusb-1.0.dylib -> build/lib/nordicsemi/../libusb/x64
nrfutil> copying nordicsemi/../libusb/LICENSE -> build/lib/nordicsemi/../libusb
nrfutil> installing to build/bdist.linux-x86_64/wheel
nrfutil> running install
nrfutil> running install_lib
nrfutil> creating build/bdist.linux-x86_64
nrfutil> creating build/bdist.linux-x86_64/wheel
nrfutil> creating build/bdist.linux-x86_64/wheel/libusb
nrfutil> copying build/lib/libusb/LICENSE -> build/bdist.linux-x86_64/wheel/libusb
nrfutil> creating build/bdist.linux-x86_64/wheel/libusb/x64
nrfutil> copying build/lib/libusb/x64/libusb-1.0.dylib -> build/bdist.linux-x86_64/wheel/libusb/x64
nrfutil> copying build/lib/libusb/x64/libusb-1.0.dll -> build/bdist.linux-x86_64/wheel/libusb/x64
nrfutil> creating build/bdist.linux-x86_64/wheel/libusb/x86
nrfutil> copying build/lib/libusb/x86/libusb-1.0.dll -> build/bdist.linux-x86_64/wheel/libusb/x86
nrfutil> copying build/lib/requirements.txt -> build/bdist.linux-x86_64/wheel
nrfutil> creating build/bdist.linux-x86_64/wheel/nordicsemi
nrfutil> creating build/bdist.linux-x86_64/wheel/nordicsemi/dfu
nrfutil> creating build/bdist.linux-x86_64/wheel/nordicsemi/dfu/tests
nrfutil> copying build/lib/nordicsemi/dfu/tests/__init__.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu/tests
nrfutil> copying build/lib/nordicsemi/dfu/tests/test_bl_dfu_sett.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu/tests
nrfutil> copying build/lib/nordicsemi/dfu/tests/test_init_packet_pb.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu/tests
nrfutil> copying build/lib/nordicsemi/dfu/tests/test_manifest.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu/tests
nrfutil> copying build/lib/nordicsemi/dfu/tests/test_nrfhex.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu/tests
nrfutil> copying build/lib/nordicsemi/dfu/tests/test_package.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu/tests
nrfutil> copying build/lib/nordicsemi/dfu/tests/test_signing.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu/tests
nrfutil> copying build/lib/nordicsemi/dfu/__init__.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu
nrfutil> copying build/lib/nordicsemi/dfu/bl_dfu_sett.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu
nrfutil> copying build/lib/nordicsemi/dfu/crc16.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu
nrfutil> copying build/lib/nordicsemi/dfu/dfu.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu
nrfutil> copying build/lib/nordicsemi/dfu/dfu_cc_pb2.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu
nrfutil> copying build/lib/nordicsemi/dfu/dfu_transport.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu
nrfutil> copying build/lib/nordicsemi/dfu/dfu_transport_ant.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu
nrfutil> copying build/lib/nordicsemi/dfu/dfu_transport_ble.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu
nrfutil> copying build/lib/nordicsemi/dfu/dfu_transport_serial.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu
nrfutil> copying build/lib/nordicsemi/dfu/dfu_trigger.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu
nrfutil> copying build/lib/nordicsemi/dfu/init_packet_pb.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu
nrfutil> copying build/lib/nordicsemi/dfu/manifest.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu
nrfutil> copying build/lib/nordicsemi/dfu/model.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu
nrfutil> copying build/lib/nordicsemi/dfu/nrfhex.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu
nrfutil> copying build/lib/nordicsemi/dfu/package.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu
nrfutil> copying build/lib/nordicsemi/dfu/signing.py -> build/bdist.linux-x86_64/wheel/nordicsemi/dfu
nrfutil> creating build/bdist.linux-x86_64/wheel/nordicsemi/lister
nrfutil> creating build/bdist.linux-x86_64/wheel/nordicsemi/lister/unix
nrfutil> copying build/lib/nordicsemi/lister/unix/__init__.py -> build/bdist.linux-x86_64/wheel/nordicsemi/lister/unix
nrfutil> copying build/lib/nordicsemi/lister/unix/unix_lister.py -> build/bdist.linux-x86_64/wheel/nordicsemi/lister/unix
nrfutil> creating build/bdist.linux-x86_64/wheel/nordicsemi/lister/windows
nrfutil> copying build/lib/nordicsemi/lister/windows/__init__.py -> build/bdist.linux-x86_64/wheel/nordicsemi/lister/windows
nrfutil> copying build/lib/nordicsemi/lister/windows/constants.py -> build/bdist.linux-x86_64/wheel/nordicsemi/lister/windows
nrfutil> copying build/lib/nordicsemi/lister/windows/lister_win32.py -> build/bdist.linux-x86_64/wheel/nordicsemi/lister/windows
nrfutil> copying build/lib/nordicsemi/lister/windows/structures.py -> build/bdist.linux-x86_64/wheel/nordicsemi/lister/windows
nrfutil> copying build/lib/nordicsemi/lister/__init__.py -> build/bdist.linux-x86_64/wheel/nordicsemi/lister
nrfutil> copying build/lib/nordicsemi/lister/device_lister.py -> build/bdist.linux-x86_64/wheel/nordicsemi/lister
nrfutil> copying build/lib/nordicsemi/lister/enumerated_device.py -> build/bdist.linux-x86_64/wheel/nordicsemi/lister
nrfutil> copying build/lib/nordicsemi/lister/lister_backend.py -> build/bdist.linux-x86_64/wheel/nordicsemi/lister
nrfutil> creating build/bdist.linux-x86_64/wheel/nordicsemi/thread
nrfutil> creating build/bdist.linux-x86_64/wheel/nordicsemi/thread/hex
nrfutil> copying build/lib/nordicsemi/thread/hex/ncp.hex -> build/bdist.linux-x86_64/wheel/nordicsemi/thread/hex
nrfutil> copying build/lib/nordicsemi/thread/__init__.py -> build/bdist.linux-x86_64/wheel/nordicsemi/thread
nrfutil> copying build/lib/nordicsemi/thread/dfu_server.py -> build/bdist.linux-x86_64/wheel/nordicsemi/thread
nrfutil> copying build/lib/nordicsemi/thread/dfu_thread.py -> build/bdist.linux-x86_64/wheel/nordicsemi/thread
nrfutil> copying build/lib/nordicsemi/thread/ncp_flasher.py -> build/bdist.linux-x86_64/wheel/nordicsemi/thread
nrfutil> copying build/lib/nordicsemi/thread/tncp.py -> build/bdist.linux-x86_64/wheel/nordicsemi/thread
nrfutil> creating build/bdist.linux-x86_64/wheel/nordicsemi/utility
nrfutil> creating build/bdist.linux-x86_64/wheel/nordicsemi/utility/tests
nrfutil> copying build/lib/nordicsemi/utility/tests/__init__.py -> build/bdist.linux-x86_64/wheel/nordicsemi/utility/tests
nrfutil> copying build/lib/nordicsemi/utility/tests/test_target_registry.py -> build/bdist.linux-x86_64/wheel/nordicsemi/utility/tests
nrfutil> copying build/lib/nordicsemi/utility/__init__.py -> build/bdist.linux-x86_64/wheel/nordicsemi/utility
nrfutil> copying build/lib/nordicsemi/utility/target_registry.py -> build/bdist.linux-x86_64/wheel/nordicsemi/utility
nrfutil> creating build/bdist.linux-x86_64/wheel/nordicsemi/zigbee
nrfutil> creating build/bdist.linux-x86_64/wheel/nordicsemi/zigbee/hex
nrfutil> copying build/lib/nordicsemi/zigbee/hex/ota.hex -> build/bdist.linux-x86_64/wheel/nordicsemi/zigbee/hex
nrfutil> creating build/bdist.linux-x86_64/wheel/nordicsemi/zigbee/tests
nrfutil> copying build/lib/nordicsemi/zigbee/tests/__init__.py -> build/bdist.linux-x86_64/wheel/nordicsemi/zigbee/tests
nrfutil> copying build/lib/nordicsemi/zigbee/tests/test_prod_config.py -> build/bdist.linux-x86_64/wheel/nordicsemi/zigbee/tests
nrfutil> copying build/lib/nordicsemi/zigbee/__init__.py -> build/bdist.linux-x86_64/wheel/nordicsemi/zigbee
nrfutil> copying build/lib/nordicsemi/zigbee/ota_file.py -> build/bdist.linux-x86_64/wheel/nordicsemi/zigbee
nrfutil> copying build/lib/nordicsemi/zigbee/ota_flasher.py -> build/bdist.linux-x86_64/wheel/nordicsemi/zigbee
nrfutil> copying build/lib/nordicsemi/zigbee/prod_config.py -> build/bdist.linux-x86_64/wheel/nordicsemi/zigbee
nrfutil> copying build/lib/nordicsemi/__init__.py -> build/bdist.linux-x86_64/wheel/nordicsemi
nrfutil> copying build/lib/nordicsemi/__main__.py -> build/bdist.linux-x86_64/wheel/nordicsemi
nrfutil> copying build/lib/nordicsemi/version.py -> build/bdist.linux-x86_64/wheel/nordicsemi
nrfutil> running install_egg_info
nrfutil> running egg_info
nrfutil> creating nrfutil.egg-info
nrfutil> writing nrfutil.egg-info/PKG-INFO
nrfutil> writing dependency_links to nrfutil.egg-info/dependency_links.txt
nrfutil> writing entry points to nrfutil.egg-info/entry_points.txt
nrfutil> writing requirements to nrfutil.egg-info/requires.txt
nrfutil> writing top-level names to nrfutil.egg-info/top_level.txt
nrfutil> writing manifest file 'nrfutil.egg-info/SOURCES.txt'
nrfutil> reading manifest file 'nrfutil.egg-info/SOURCES.txt'
nrfutil> adding license file 'LICENSE'
nrfutil> writing manifest file 'nrfutil.egg-info/SOURCES.txt'
nrfutil> Copying nrfutil.egg-info to build/bdist.linux-x86_64/wheel/nrfutil-6.1.3-py3.9.egg-info
nrfutil> running install_scripts
nrfutil> adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
nrfutil> creating build/bdist.linux-x86_64/wheel/nrfutil-6.1.3.dist-info/WHEEL
nrfutil> creating 'dist/nrfutil-6.1.3-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
nrfutil> adding 'requirements.txt'
nrfutil> adding 'libusb/LICENSE'
nrfutil> adding 'libusb/x64/libusb-1.0.dll'
nrfutil> adding 'libusb/x64/libusb-1.0.dylib'
nrfutil> adding 'libusb/x86/libusb-1.0.dll'
nrfutil> adding 'nordicsemi/__init__.py'
nrfutil> adding 'nordicsemi/__main__.py'
nrfutil> adding 'nordicsemi/version.py'
nrfutil> adding 'nordicsemi/dfu/__init__.py'
nrfutil> adding 'nordicsemi/dfu/bl_dfu_sett.py'
nrfutil> adding 'nordicsemi/dfu/crc16.py'
nrfutil> adding 'nordicsemi/dfu/dfu.py'
nrfutil> adding 'nordicsemi/dfu/dfu_cc_pb2.py'
nrfutil> adding 'nordicsemi/dfu/dfu_transport.py'
nrfutil> adding 'nordicsemi/dfu/dfu_transport_ant.py'
nrfutil> adding 'nordicsemi/dfu/dfu_transport_ble.py'
nrfutil> adding 'nordicsemi/dfu/dfu_transport_serial.py'
nrfutil> adding 'nordicsemi/dfu/dfu_trigger.py'
nrfutil> adding 'nordicsemi/dfu/init_packet_pb.py'
nrfutil> adding 'nordicsemi/dfu/manifest.py'
nrfutil> adding 'nordicsemi/dfu/model.py'
nrfutil> adding 'nordicsemi/dfu/nrfhex.py'
nrfutil> adding 'nordicsemi/dfu/package.py'
nrfutil> adding 'nordicsemi/dfu/signing.py'
nrfutil> adding 'nordicsemi/dfu/tests/__init__.py'
nrfutil> adding 'nordicsemi/dfu/tests/test_bl_dfu_sett.py'
nrfutil> adding 'nordicsemi/dfu/tests/test_init_packet_pb.py'
nrfutil> adding 'nordicsemi/dfu/tests/test_manifest.py'
nrfutil> adding 'nordicsemi/dfu/tests/test_nrfhex.py'
nrfutil> adding 'nordicsemi/dfu/tests/test_package.py'
nrfutil> adding 'nordicsemi/dfu/tests/test_signing.py'
nrfutil> adding 'nordicsemi/lister/__init__.py'
nrfutil> adding 'nordicsemi/lister/device_lister.py'
nrfutil> adding 'nordicsemi/lister/enumerated_device.py'
nrfutil> adding 'nordicsemi/lister/lister_backend.py'
nrfutil> adding 'nordicsemi/lister/unix/__init__.py'
nrfutil> adding 'nordicsemi/lister/unix/unix_lister.py'
nrfutil> adding 'nordicsemi/lister/windows/__init__.py'
nrfutil> adding 'nordicsemi/lister/windows/constants.py'
nrfutil> adding 'nordicsemi/lister/windows/lister_win32.py'
nrfutil> adding 'nordicsemi/lister/windows/structures.py'
nrfutil> adding 'nordicsemi/thread/__init__.py'
nrfutil> adding 'nordicsemi/thread/dfu_server.py'
nrfutil> adding 'nordicsemi/thread/dfu_thread.py'
nrfutil> adding 'nordicsemi/thread/ncp_flasher.py'
nrfutil> adding 'nordicsemi/thread/tncp.py'
nrfutil> adding 'nordicsemi/thread/hex/ncp.hex'
nrfutil> adding 'nordicsemi/utility/__init__.py'
nrfutil> adding 'nordicsemi/utility/target_registry.py'
nrfutil> adding 'nordicsemi/utility/tests/__init__.py'
nrfutil> adding 'nordicsemi/utility/tests/test_target_registry.py'
nrfutil> adding 'nordicsemi/zigbee/__init__.py'
nrfutil> adding 'nordicsemi/zigbee/ota_file.py'
nrfutil> adding 'nordicsemi/zigbee/ota_flasher.py'
nrfutil> adding 'nordicsemi/zigbee/prod_config.py'
nrfutil> adding 'nordicsemi/zigbee/hex/ota.hex'
nrfutil> adding 'nordicsemi/zigbee/tests/__init__.py'
nrfutil> adding 'nordicsemi/zigbee/tests/test_prod_config.py'
nrfutil> adding 'nrfutil-6.1.3.dist-info/LICENSE'
nrfutil> adding 'nrfutil-6.1.3.dist-info/METADATA'
nrfutil> adding 'nrfutil-6.1.3.dist-info/WHEEL'
nrfutil> adding 'nrfutil-6.1.3.dist-info/entry_points.txt'
nrfutil> adding 'nrfutil-6.1.3.dist-info/top_level.txt'
nrfutil> adding 'nrfutil-6.1.3.dist-info/RECORD'
nrfutil> removing build/bdist.linux-x86_64/wheel
nrfutil> Finished executing setuptoolsBuildPhase
nrfutil> installing
nrfutil> Executing pipInstallPhase
nrfutil> /build/source/dist /build/source
nrfutil> Processing ./nrfutil-6.1.3-py3-none-any.whl
nrfutil> Requirement already satisfied: click in /nix/store/pg3rsj8mgxv828764bjpy2ynv4ax1hq5-python3.9-click-8.0.2/lib/python3.9/site-packages (from nrfutil==6.1.3) (8.0.2)
nrfutil> Requirement already satisfied: piccata in /nix/store/nzhgr41h54ggv4nhz7k7m2k7kpfsxrri-python3.9-piccata-2.0.0/lib/python3.9/site-packages (from nrfutil==6.1.3) (2.0.0)
nrfutil> Requirement already satisfied: intelhex in /nix/store/l9y0cg8d79ia3q0zhfyyas06cw4qss33-python3.9-intelhex-2.3.0/lib/python3.9/site-packages (from nrfutil==6.1.3) (2.3.0)
nrfutil> Requirement already satisfied: crcmod in /nix/store/dbfvxplhvhqahiyncpc1xhkh95ay5p0y-python3.9-crcmod-1.7/lib/python3.9/site-packages (from nrfutil==6.1.3) (1.7)
nrfutil> Requirement already satisfied: pyyaml in /nix/store/v4hhw9hikcc98vxmiyzq6p2mgrwszscp-python3.9-PyYAML-5.4.1.1/lib/python3.9/site-packages (from nrfutil==6.1.3) (5.4.1)
nrfutil> Requirement already satisfied: tqdm in /nix/store/w0qncv94l1wjmg4w9iq2yps9w2cfcfpb-python3.9-tqdm-4.62.3/lib/python3.9/site-packages (from nrfutil==6.1.3) (4.62.3)
nrfutil> Requirement already satisfied: pyserial in /nix/store/dgp3mvkfnf6v0bz0qbh94cxqhi1hld4i-python3.9-pyserial-3.5/lib/python3.9/site-packages (from nrfutil==6.1.3) (3.5)
nrfutil> Requirement already satisfied: pc-ble-driver-py>=0.16.1 in /nix/store/5n4sfx5siz32k3clpsxvwfcsr3lvm0jk-python3.9-pc-ble-driver-py-0.16.1/lib/python3.9/site-packages (from nrfutil==6.1.3) (0.16.1)
nrfutil> Requirement already satisfied: protobuf in /nix/store/84lmvs5211kkp7r7s88fcarqjxizfrym-python3.9-protobuf-3.18.0/lib/python3.9/site-packages (from nrfutil==6.1.3) (3.18.0)
nrfutil> Requirement already satisfied: libusb1==1.9.3 in /nix/store/rbwns1kamzr2d8rk1h3w5mwbaa6m2xlq-python3.9-libusb1-1.9.3/lib/python3.9/site-packages (from nrfutil==6.1.3) (1.9.3)
nrfutil> Requirement already satisfied: pyspinel>=1.0.0a3 in /nix/store/l7appkmn0k36cqh5fl73i2bfj08rzq1w-python3.9-pyspinel-unstable-2021-08-19/lib/python3.9/site-packages (from nrfutil==6.1.3) (1.0.3)
nrfutil> Requirement already satisfied: ecdsa in /nix/store/h14y9gs3m48n74m58bi5p4lkswy7yy2a-python3.9-ecdsa-0.17.0/lib/python3.9/site-packages (from nrfutil==6.1.3) (0.17.0)
nrfutil> Requirement already satisfied: cryptography in /nix/store/09gdhd7z0cjrdd4m9czpjjbnx815hdlb-python3.9-cryptography-3.4.8/lib/python3.9/site-packages (from pc-ble-driver-py>=0.16.1->nrfutil==6.1.3) (3.4.8)
nrfutil> Requirement already satisfied: wrapt in /nix/store/vrrl3sn33zds6xwann020dfwbaxrw5gw-python3.9-wrapt-1.13.1/lib/python3.9/site-packages (from pc-ble-driver-py>=0.16.1->nrfutil==6.1.3) (1.13.1)
nrfutil> Requirement already satisfied: cffi>=1.12 in /nix/store/wf8vlq8gibp76vp816yw0fxjlc5ldphs-python3.9-cffi-1.14.6/lib/python3.9/site-packages (from cryptography->pc-ble-driver-py>=0.16.1->nrfutil==6.1.3) (1.14.6)
nrfutil> Requirement already satisfied: pycparser in /nix/store/4flpmcvw0p795bx1s9lnam7kyl7qhviv-python3.9-pycparser-2.20/lib/python3.9/site-packages (from cffi>=1.12->cryptography->pc-ble-driver-py>=0.16.1->nrfutil==6.1.3) (2.20)
nrfutil> Requirement already satisfied: six>=1.9.0 in /nix/store/7ixnxb28f4sg2c08a1pnp3yxdb0h48cs-python3.9-six-1.16.0/lib/python3.9/site-packages (from ecdsa->nrfutil==6.1.3) (1.16.0)
nrfutil> Installing collected packages: nrfutil
nrfutil> Successfully installed nrfutil-6.1.3
nrfutil> /build/source
nrfutil> Finished executing pipInstallPhase
nrfutil> post-installation fixup
nrfutil> shrinking RPATHs of ELF executables and libraries in /nix/store/qlhl1snsbrlnh60nsbbsbmpi2c4qv110-nrfutil-6.1.3
nrfutil> strip is /nix/store/4g5fidyk19akng9n91cql60ylrjq93s6-gcc-wrapper-10.3.0/bin/strip
nrfutil> stripping (with command strip and flags -S) in /nix/store/qlhl1snsbrlnh60nsbbsbmpi2c4qv110-nrfutil-6.1.3/lib  /nix/store/qlhl1snsbrlnh60nsbbsbmpi2c4qv110-nrfutil-6.1.3/bin
nrfutil> patching script interpreter paths in /nix/store/qlhl1snsbrlnh60nsbbsbmpi2c4qv110-nrfutil-6.1.3
nrfutil> checking for references to /build/ in /nix/store/qlhl1snsbrlnh60nsbbsbmpi2c4qv110-nrfutil-6.1.3...
nrfutil> Rewriting #!/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/bin/python3.9 to #!/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6
nrfutil> wrapping `/nix/store/qlhl1snsbrlnh60nsbbsbmpi2c4qv110-nrfutil-6.1.3/bin/nrfutil'...
nrfutil> Executing pythonRemoveTestsDir
nrfutil> Finished executing pythonRemoveTestsDir
nrfutil> running install tests
nrfutil> no Makefile or custom installCheckPhase, doing nothing
nrfutil> pythonCatchConflictsPhase
nrfutil> pythonRemoveBinBytecodePhase
nrfutil> pythonImportsCheckPhase
nrfutil> Executing pythonImportsCheckPhase
nrfutil> setuptoolsCheckPhase
nrfutil> Executing setuptoolsCheckPhase
nrfutil> /nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/lib/python3.9/distutils/dist.py:274: UserWarning: Unknown distribution option: 'zipfile'
nrfutil>   warnings.warn(msg)
nrfutil> /nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/lib/python3.9/distutils/dist.py:274: UserWarning: Unknown distribution option: 'console'
nrfutil>   warnings.warn(msg)
nrfutil> running test
nrfutil> WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
nrfutil> running egg_info
nrfutil> writing nrfutil.egg-info/PKG-INFO
nrfutil> writing dependency_links to nrfutil.egg-info/dependency_links.txt
nrfutil> writing entry points to nrfutil.egg-info/entry_points.txt
nrfutil> writing requirements to nrfutil.egg-info/requires.txt
nrfutil> writing top-level names to nrfutil.egg-info/top_level.txt
nrfutil> reading manifest file 'nrfutil.egg-info/SOURCES.txt'
nrfutil> adding license file 'LICENSE'
nrfutil> writing manifest file 'nrfutil.egg-info/SOURCES.txt'
nrfutil> running build_ext
nrfutil> .........................................................F.
nrfutil> ======================================================================
nrfutil> FAIL: test_dfu_ble_address (test_cli.TestManifest)
nrfutil> ----------------------------------------------------------------------
nrfutil> Traceback (most recent call last):
nrfutil>   File "/build/source/tests/test_cli.py", line 45, in test_dfu_ble_address
nrfutil>     self.assertTrue('Board not found' in str(result.exception))
nrfutil> AssertionError: False is not true
nrfutil> ----------------------------------------------------------------------
nrfutil> Ran 59 tests in 1.031s
nrfutil> FAILED (failures=1)
error: builder for '/nix/store/pczdzagji2jixnwl9sp77bsvids2rvdq-nrfutil-6.1.3.drv' failed with exit code 1;
       last 10 log lines:
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/build/source/tests/test_cli.py", line 45, in test_dfu_ble_address
       >     self.assertTrue('Board not found' in str(result.exception))
       > AssertionError: False is not true
       >
       > ----------------------------------------------------------------------
       > Ran 59 tests in 1.031s
       >
       > FAILED (failures=1)
       For full logs, run 'nix log /nix/store/pczdzagji2jixnwl9sp77bsvids2rvdq-nrfutil-6.1.3.drv'.
```

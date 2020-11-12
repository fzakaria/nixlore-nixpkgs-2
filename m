From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_fwupd:_1.4.6_=E2=86=92_1.5.1?=
Date: Thu, 12 Nov 2020 00:04:03 +0000
Message-ID: <101826.c725732753@nixpkgs.nixlore.dev>
In-Reply-To: <101826@nixpkgs.nixlore.dev>
References: <101826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101826#issuecomment-725732753
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is failing at install for me

 fail log
```
install flags: install
[0/1] Installing files.
Installing libfwupd/libfwupd.so.2.0.0 to /nix/store/bn19qh6a8ba8kfslf9mlg2fypasmrir6-fwupd-1.5.1-lib/lib
Installing libfwupd/Fwupd-2.0.gir to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/gir-1.0
Installing libfwupd/Fwupd-2.0.typelib to /nix/store/bn19qh6a8ba8kfslf9mlg2fypasmrir6-fwupd-1.5.1-lib/lib/girepository-1.0
Installing libfwupd/fwupd.vapi to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/vala/vapi
Installing policy/org.freedesktop.fwupd.policy to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/polkit-1/actions
Installing data/remotes.d/org.freedesktop.fwupd.remotes.lvfs.metainfo.xml to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/metainfo
Installing data/remotes.d/org.freedesktop.fwupd.remotes.lvfs-testing.metainfo.xml to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/metainfo
Installing data/installed-tests/fakedevice123.cab to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/share/installed-tests/fwupd
Installing data/installed-tests/fakedevice124.cab to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/share/installed-tests/fwupd
Installing libfwupdplugin/libfwupdplugin.so.1.0.0 to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib
Installing libfwupdplugin/FwupdPlugin-1.0.gir to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/gir-1.0
Installing libfwupdplugin/FwupdPlugin-1.0.typelib to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/girepository-1.0
Installing libfwupdplugin/fwupdplugin.vapi to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/vala/vapi
Installing src/fwupdmgr to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin
Installing src/fwupdagent to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin
Installing src/fwupdoffline to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/libexec/fwupd
Installing src/fwupdtool to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin
Installing src/fwupdmgr.1 to /nix/store/jb7z5l9m1487wkr6j31crqkd8srizfvw-fwupd-1.5.1-man/share/man/man1
Installing src/fwupdagent.1 to /nix/store/jb7z5l9m1487wkr6j31crqkd8srizfvw-fwupd-1.5.1-man/share/man/man1
Installing src/fwupdtool.1 to /nix/store/jb7z5l9m1487wkr6j31crqkd8srizfvw-fwupd-1.5.1-man/share/man/man1
Installing src/fwupd to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/libexec/fwupd
Installing plugins/acpi-dmar/libfu_plugin_acpi_dmar.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/acpi-dmar/acpi-dmar-self-test to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/libexec/installed-tests/fwupd
Installing plugins/acpi-facp/libfu_plugin_acpi_facp.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/acpi-facp/acpi-facp-self-test to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/libexec/installed-tests/fwupd
Installing plugins/bcm57xx/libfu_plugin_bcm57xx.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/bcm57xx/bcm57xx-self-test to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/libexec/installed-tests/fwupd
Installing plugins/bios/libfu_plugin_bios.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/ccgx/libfu_plugin_ccgx.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/cros-ec/libfu_plugin_cros_ec.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/cpu/libfu_plugin_cpu.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/cpu/fwupd-detect-cet to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/libexec/fwupd
Installing plugins/dfu/libfu_plugin_dfu.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/dfu/dfu-tool to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin
Installing plugins/dfu/dfu-tool.1 to /nix/store/jb7z5l9m1487wkr6j31crqkd8srizfvw-fwupd-1.5.1-man/share/man/man1
Installing plugins/dfu/dfu-self-test to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/libexec/installed-tests/fwupd
Installing plugins/colorhug/libfu_plugin_colorhug.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/ebitdo/libfu_plugin_ebitdo.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/ep963x/libfu_plugin_ep963x.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/fastboot/libfu_plugin_fastboot.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/fresco-pd/libfu_plugin_fresco_pd.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/iommu/libfu_plugin_iommu.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/jabra/libfu_plugin_jabra.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/linux-lockdown/libfu_plugin_linux_lockdown.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/linux-sleep/libfu_plugin_linux_sleep.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/linux-swap/libfu_plugin_linux_swap.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/linux-swap/linux-swap-self-test to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/libexec/installed-tests/fwupd
Installing plugins/linux-tainted/libfu_plugin_linux_tainted.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/steelseries/libfu_plugin_steelseries.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/dell-dock/libfu_plugin_dell_dock.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/nitrokey/libfu_plugin_nitrokey.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/nitrokey/nitrokey-self-test to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/libexec/installed-tests/fwupd
Installing plugins/pci-bcr/libfu_plugin_pci_bcr.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/pci-mei/libfu_plugin_pci_mei.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/platform-integrity/libfu_plugin_platform_integrity.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/rts54hid/libfu_plugin_rts54hid.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/rts54hub/libfu_plugin_rts54hub.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/solokey/libfu_plugin_solokey.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/synaptics-cxaudio/libfu_plugin_synaptics_cxaudio.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/synaptics-prometheus/libfu_plugin_synaptics_prometheus.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/synaptics-prometheus/synaptics-prometheus-self-test to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/libexec/installed-tests/fwupd
Installing plugins/test/libfu_plugin_test.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/test/libfu_plugin_invalid.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/upower/libfu_plugin_upower.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/wacom-usb/libfu_plugin_wacom_usb.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/wacom-usb/wacom-usb-self-test to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/libexec/installed-tests/fwupd
Installing plugins/vli/libfu_plugin_vli.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/vli/vli-self-test to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/libexec/installed-tests/fwupd
Installing plugins/goodix-moc/libfu_plugin_goodixmoc.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/msr/libfu_plugin_msr.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/ata/libfu_plugin_ata.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/ata/ata-self-test to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/libexec/installed-tests/fwupd
Installing plugins/elantp/libfu_plugin_elantp.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/logitech-hidpp/libfu_plugin_logitech_hidpp.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/optionrom/libfu_plugin_optionrom.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/optionrom/optionrom-self-test to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/libexec/installed-tests/fwupd
Installing plugins/superio/libfu_plugin_superio.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/synaptics-rmi/libfu_plugin_synaptics_rmi.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/thelio-io/libfu_plugin_thelio_io.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/wacom-raw/libfu_plugin_wacom_raw.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/logind/libfu_plugin_logind.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/csr/libfu_plugin_csr.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/tpm/libfu_plugin_tpm.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/tpm-eventlog/libfu_plugin_tpm_eventlog.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/tpm-eventlog/fwupdtpmevlog to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin
Installing plugins/tpm-eventlog/fwupdtpmevlog.1 to /nix/store/jb7z5l9m1487wkr6j31crqkd8srizfvw-fwupd-1.5.1-man/share/man/man1
Installing plugins/emmc/libfu_plugin_emmc.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/nvme/libfu_plugin_nvme.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/nvme/nvme-self-test to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/libexec/installed-tests/fwupd
Installing plugins/altos/libfu_plugin_altos.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/amt/libfu_plugin_amt.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/thunderbolt/libfu_plugin_thunderbolt.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/redfish/libfu_plugin_redfish.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/redfish/redfish-self-test to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/libexec/installed-tests/fwupd
Installing plugins/dell/libfu_plugin_dell.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/dell-esrt/libfu_plugin_dell_esrt.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/synaptics-mst/libfu_plugin_synaptics_mst.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/synaptics-mst/synaptics-mst-self-test to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/libexec/installed-tests/fwupd
Installing plugins/uefi/efi/fwupdx64.efi to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/libexec/fwupd/efi
Installing plugins/uefi/libfu_plugin_uefi.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/uefi/fwupdate to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin
Installing plugins/uefi/fwupdate.1 to /nix/store/jb7z5l9m1487wkr6j31crqkd8srizfvw-fwupd-1.5.1-man/share/man/man1
Installing plugins/uefi-recovery/libfu_plugin_uefi_recovery.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/uefi-dbx/libfu_plugin_uefi_dbx.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing plugins/uefi-dbx/uefi-dbx-self-test to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/libexec/installed-tests/fwupd
Installing plugins/uefi-dbx/dbxtool to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin
Installing plugins/uefi-dbx/dbxtool.1 to /nix/store/jb7z5l9m1487wkr6j31crqkd8srizfvw-fwupd-1.5.1-man/share/man/man1
Installing plugins/coreboot/libfu_plugin_coreboot.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
Installing /build/fwupd-1.5.1/libfwupd/fwupd.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1
Installing /build/fwupd-1.5.1/libfwupd/fwupd-client.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupd
Installing /build/fwupd-1.5.1/libfwupd/fwupd-client-sync.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupd
Installing /build/fwupd-1.5.1/libfwupd/fwupd-common.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupd
Installing /build/fwupd-1.5.1/libfwupd/fwupd-deprecated.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupd
Installing /build/fwupd-1.5.1/libfwupd/fwupd-device.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupd
Installing /build/fwupd-1.5.1/libfwupd/fwupd-enums.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupd
Installing /build/fwupd-1.5.1/libfwupd/fwupd-error.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupd
Installing /build/fwupd-1.5.1/libfwupd/fwupd-remote.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupd
Installing /build/fwupd-1.5.1/libfwupd/fwupd-security-attr.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupd
Installing /build/fwupd-1.5.1/libfwupd/fwupd-release.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupd
Installing /build/fwupd-1.5.1/libfwupd/fwupd-plugin.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupd
Installing /build/fwupd-1.5.1/build/libfwupd/fwupd-version.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupd
Installing /build/fwupd-1.5.1/libfwupdplugin/fwupdplugin.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-archive.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-cabinet.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-chunk.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-common.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-common-cab.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-common-guid.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-common-version.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-device.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-device-metadata.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-device-locker.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-dfu-firmware.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-volume.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-firmware.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-firmware-common.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-firmware-image.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-fmap-firmware.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-hwids.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-ihex-firmware.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-io-channel.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-plugin.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-quirks.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-security-attrs.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-smbios.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-srec-firmware.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-efivar.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-udev-device.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-usb-device.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-hid-device.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/libfwupdplugin/fu-plugin-vfuncs.h to /nix/store/jrdprrlxmbvhqp9jkccrlp12fm36qyrw-fwupd-1.5.1-dev/include/fwupd-1/libfwupdplugin
Installing /build/fwupd-1.5.1/build/meson-private/fwupd.pc to /nix/store/bn19qh6a8ba8kfslf9mlg2fypasmrir6-fwupd-1.5.1-lib/lib/pkgconfig
Installing /build/fwupd-1.5.1/build/meson-private/fwupd.deps to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/vala/vapi
Installing /build/fwupd-1.5.1/policy/org.freedesktop.fwupd.rules to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/polkit-1/rules.d
Installing /build/fwupd-1.5.1/data/pki/GPG-KEY-Hughski-Limited to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/etc/pki/fwupd
Installing /build/fwupd-1.5.1/data/pki/GPG-KEY-Linux-Foundation-Firmware to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/etc/pki/fwupd
Installing /build/fwupd-1.5.1/data/pki/GPG-KEY-Linux-Vendor-Firmware-Service to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/etc/pki/fwupd
Installing /build/fwupd-1.5.1/data/pki/GPG-KEY-Linux-Foundation-Metadata to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/etc/pki/fwupd-metadata
Installing /build/fwupd-1.5.1/data/pki/GPG-KEY-Linux-Vendor-Firmware-Service to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/etc/pki/fwupd-metadata
Installing /build/fwupd-1.5.1/data/pki/LVFS-CA.pem to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/etc/pki/fwupd
Installing /build/fwupd-1.5.1/data/pki/LVFS-CA.pem to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/etc/pki/fwupd-metadata
Installing /build/fwupd-1.5.1/data/remotes.d/lvfs.conf to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/etc/fwupd/remotes.d
Installing /build/fwupd-1.5.1/data/remotes.d/lvfs-testing.conf to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/etc/fwupd/remotes.d
Installing /build/fwupd-1.5.1/data/remotes.d/README.md to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/remotes.d/vendor/firmware
Installing /build/fwupd-1.5.1/build/data/remotes.d/vendor.conf to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/etc/fwupd/remotes.d
Installing /build/fwupd-1.5.1/build/data/remotes.d/vendor-directory.conf to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/etc/fwupd/remotes.d
Installing /build/fwupd-1.5.1/data/bash-completion/fwupdagent to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/bash-completion/completions
Installing /build/fwupd-1.5.1/build/data/bash-completion/fwupdtool to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/bash-completion/completions
Installing /build/fwupd-1.5.1/build/data/bash-completion/fwupdmgr to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/bash-completion/completions
Installing /build/fwupd-1.5.1/data/fish-completion/fwupdmgr.fish to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fish/vendor_completions.d
Installing /build/fwupd-1.5.1/data/motd/fwupd-refresh.timer to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/lib/systemd/system
Installing /build/fwupd-1.5.1/data/motd/fwupd-refresh.preset to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/lib/systemd/system-preset
Installing /build/fwupd-1.5.1/build/data/motd/fwupd-refresh.service to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/lib/systemd/system
Installing /build/fwupd-1.5.1/build/data/installed-tests/fwupdmgr.test to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/share/installed-tests/fwupd
Installing /build/fwupd-1.5.1/build/data/installed-tests/fwupd.test to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/share/installed-tests/fwupd
Installing /build/fwupd-1.5.1/data/installed-tests/fwupdmgr.sh to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/share/installed-tests/fwupd
Installing /build/fwupd-1.5.1/data/installed-tests/fwupd-tests.xml to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/share/installed-tests/fwupd
Installing /build/fwupd-1.5.1/data/installed-tests/fwupd.sh to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/libexec/installed-tests/fwupd
Installing /build/fwupd-1.5.1/build/data/installed-tests/fwupd-tests.conf to /nix/store/xmn0jd3igdik2qvnnczan7r2f29fphza-fwupd-1.5.1-installedTests/etc/fwupd/remotes.d
Installing /build/fwupd-1.5.1/data/daemon.conf to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/etc/fwupd
Installing /build/fwupd-1.5.1/data/org.freedesktop.fwupd.metainfo.xml to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/metainfo
Installing /build/fwupd-1.5.1/data/org.freedesktop.fwupd.svg to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/icons/hicolor/scalable/apps
Installing /build/fwupd-1.5.1/data/org.freedesktop.fwupd.conf to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/dbus-1/system.d
Installing /build/fwupd-1.5.1/data/90-fwupd-devices.rules to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/lib/udev/rules.d
Installing /build/fwupd-1.5.1/build/data/fwupd-offline-update.service to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/lib/systemd/system
Installing /build/fwupd-1.5.1/build/data/fwupd.service to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/lib/systemd/system
Installing /build/fwupd-1.5.1/build/data/fwupd.shutdown to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/lib/systemd/system-shutdown
Installing /build/fwupd-1.5.1/build/data/org.freedesktop.fwupd.service to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/dbus-1/system-services
Installing /build/fwupd-1.5.1/build/meson-private/fwupdplugin.pc to /nix/store/bn19qh6a8ba8kfslf9mlg2fypasmrir6-fwupd-1.5.1-lib/lib/pkgconfig
Installing /build/fwupd-1.5.1/build/meson-private/fwupdplugin.deps to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/vala/vapi
Installing /build/fwupd-1.5.1/src/org.freedesktop.fwupd.xml to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/dbus-1/interfaces
Installing /build/fwupd-1.5.1/plugins/bcm57xx/bcm57xx.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/ccgx/ccgx-ids.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/ccgx/ccgx.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/cros-ec/cros-ec.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/cpu/cpu.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/dfu/dfu.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/colorhug/colorhug.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/ebitdo/ebitdo.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/ep963x/ep963x.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/fastboot/fastboot.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/fresco-pd/fresco-pd.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/iommu/iommu.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/jabra/jabra.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/steelseries/steelseries.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/dell-dock/dell-dock.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/nitrokey/nitrokey.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/pci-bcr/pci-bcr.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/pci-mei/pci-mei.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installing /build/fwupd-1.5.1/plugins/platform-integrity/platform-integrity.quirk to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/share/fwupd/quirks.d
Installation failed due to insufficient permissions.
Attempting to use polkit to gain elevated privileges...
pkexec must be setuid root
FAILED: meson-install 
```
It wants to call into pkexec too since it fails with `insufficient permissions`, it would be interesting if we could patch meson to not do that in build sandbox. There also seems to be some weird paths in the build log
```
Installing plugins/superio/libfu_plugin_superio.so to /nix/store/vnwpggf325khlmyfa2y67h3lk72vr36k-fwupd-1.5.1/bin/../lib/fwupd-plugins-3
```
/bin/../lib/?

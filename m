From: "baronleonardo" <baronleonardo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4-power-manager applet keeps crashing when clicked
Date: Mon, 22 Aug 2022 12:37:51 +0000
Message-ID: <187864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187864
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
xfce4-power-manager applet keeps crashing when clicked (this happens when the battery is charging)

### Steps To Reproduce
Steps to reproduce the behavior:
1. charge the battery
2. left click on the battery applet

### Additional context
This is the dumped core

```
Module linux-vdso.so.1 with build-id 9fd24a06a8d870d1596fc7f31a61d4c9ca7f4d29
                                                 Module librsvg-2.so.2 without build-id.
                                                 Module libpixbufloader-svg.so without build-id.
                                                 Module libgvfscommon.so without build-id.
                                                 Module libgvfsdbus.so without build-id.
                                                 Module libxfconfgsettingsbackend.so without build-id.
                                                 Module libX11-xcb.so.1 without build-id.
                                                 Module libxcb-util.so.1 without build-id.
                                                 Module libgthread-2.0.so.0 with build-id 37a34959a64dadeaf7a5c5961ae5f6c0a35369a1
                                                 Module libstartup-notification-1.so.0 without build-id.
                                                 Module libuuid.so.1 with build-id 424735be292df641939a328e3e4a890c8e10b81d
                                                 Module libupower-glib.so.3 without build-id.
                                                 Module libxfconf-0.so.3 without build-id.
                                                 Module libxfce4ui-2.so.0 without build-id.
                                                 Module libICE.so.6 without build-id.
                                                 Module libSM.so.6 without build-id.
                                                 Module libxfce4powermanager.so without build-id.
                                                 Module libgpg-error.so.0 without build-id.
                                                 Module libgcrypt.so.20 without build-id.
                                                 Module libcap.so.2 without build-id.
                                                 Module liblz4.so.1 without build-id.
                                                 Module libzstd.so.1 without build-id.
                                                 Module liblzma.so.5 without build-id.
                                                 Module libgcc_s.so.1 without build-id.
                                                 Module libstdc++.so.6 without build-id.
                                                 Module libicudata.so.71 without build-id.
                                                 Module libsystemd.so.0 without build-id.
                                                 Module libdatrie.so.1 without build-id.
                                                 Module libblkid.so.1 with build-id 2149d91cd562c15934bb1fb14fe38a058562a244
                                                 Module libGLX.so.0 without build-id.
                                                 Module libXdmcp.so.6 without build-id.
                                                 Module libXau.so.6 without build-id.
                                                 Module libGLdispatch.so.0 without build-id.
                                                 Module libxml2.so.2 without build-id.
                                                 Module libjson-glib-1.0.so.0 without build-id.
                                                 Module libsqlite3.so.0 with build-id 70fe6ea0a9a62acc946f7c1a019aaf3459825e0e
                                                 Module libicui18n.so.71 without build-id.
                                                 Module libicuuc.so.71 without build-id.
                                                 Module libatspi.so.0 without build-id.
                                                 Module libdbus-1.so.3 without build-id.
                                                 Module libexpat.so.1 without build-id.
                                                 Module libbz2.so.1 without build-id.
                                                 Module libgraphite2.so.3 without build-id.
                                                 Module libthai.so.0 without build-id.
                                                 Module ld-linux-x86-64.so.2 with build-id be40dff27d23280ccef152a0067e746b65ca65b4
                                                 Module libpcre.so.1 without build-id.
                                                 Module libffi.so.8 without build-id.
                                                 Module libselinux.so.1 without build-id.
                                                 Module libmount.so.1 with build-id 3f6e26ca59486c7eca79acb5698ba8e4efb75cc8
                                                 Module libjpeg.so.62 without build-id.
                                                 Module libpthread.so.0 with build-id a4cb2baceb5e63ba11129ee4dbe8dd1f0883ff53
                                                 Module librt.so.1 with build-id ffa854f8316bcb50b1f2f653e0bb5aa48d73ff64
                                                 Module libGL.so.1 without build-id.
                                                 Module libXrender.so.1 without build-id.
                                                 Module libxcb-render.so.0 without build-id.
                                                 Module libxcb.so.1 without build-id.
                                                 Module libxcb-shm.so.0 without build-id.
                                                 Module libpng16.so.16 without build-id.
                                                 Module libdl.so.2 with build-id 0683b5d0bb338266b07a2ab4357a6af4218ae899
                                                 Module libEGL.so.1 without build-id.
                                                 Module libfreetype.so.6 without build-id.
                                                 Module libpixman-1.so.0 with build-id 947d14c759ca607bb30d0988ea7092c10ea6d3a7
                                                 Module libXinerama.so.1 without build-id.
                                                 Module libXrandr.so.2 without build-id.
                                                 Module libXcomposite.so.1 without build-id.
                                                 Module libXcursor.so.1 without build-id.
                                                 Module libXext.so.6 without build-id.
                                                 Module libwayland-egl.so.1 with build-id 1b55448602086925afcc6871fd58f56035e5ca3f
                                                 Module libwayland-cursor.so.0 with build-id 11639900202d426b2e2fac456edc1b957d11a679
                                                 Module libwayland-client.so.0 with build-id 5567c0992635038297bfbbfe1307a87ed1f27332
                                                 Module libxkbcommon.so.0 without build-id.
                                                 Module libXfixes.so.3 without build-id.
                                                 Module libtracker-sparql-3.0.so.0 without build-id.
                                                 Module libatk-bridge-2.0.so.0 without build-id.
                                                 Module libX11.so.6 without build-id.
                                                 Module libXi.so.6 without build-id.
                                                 Module libepoxy.so.0 without build-id.
                                                 Module libfribidi.so.0 without build-id.
                                                 Module libfontconfig.so.1 without build-id.
                                                 Module libpangoft2-1.0.so.0 without build-id.
                                                 Module libm.so.6 with build-id 49cf4fe091066a1d164ac7534f7e922c09408634
                                                 Module libcairo-gobject.so.2 with build-id f43f5e4ae64373d347d496200669de4f8dcbae3a
                                                 Module libatk-1.0.so.0 without build-id.
                                                 Module libharfbuzz.so.0 without build-id.
                                                 Module libpango-1.0.so.0 without build-id.
                                                 Module libpangocairo-1.0.so.0 without build-id.
                                                 Module libz.so.1 without build-id.
                                                 Module libc.so.6 with build-id b8955b167037e2b110df91adf633802aa3c6e711
                                                 Module libglib-2.0.so.0 with build-id f8ed057db37a3cea8a22bcdd531877a367c252a4
                                                 Module libxfce4util.so.7 without build-id.
                                                 Module libgmodule-2.0.so.0 with build-id daa7fe6a681f09d1969aae8c6a45160f96847f9e
                                                 Module libgobject-2.0.so.0 with build-id db21389be3bf75d760f026f1d295ba4c1c68993a
                                                 Module libgio-2.0.so.0 with build-id 8690ecfc8843d8bc30680def255db6bf1aeb509d
                                                 Module libgdk_pixbuf-2.0.so.0 with build-id d04085875e05691ed78b70a8b2f39d0b57b243c3
                                                 Module libcairo.so.2 with build-id 3c21f196a573484b840ecd91a78b9fb79bc738fe
                                                 Module libgdk-3.so.0 with build-id abbdb8f739900069ab0dc179292331f98af8e37e
                                                 Module libgtk-3.so.0 with build-id cdb7c83a89cb61388ad185d76593819981c1937a
                                                 Module libxfce4panel-2.0.so.4 without build-id.
                                                 Module wrapper-2.0 without build-id.
                                                 Stack trace of thread 348707:
                                                 #0  0x00007fd41356502e gtk_widget_dispose (libgtk-3.so.0 + 0x34f02e)
                                                 #1  0x00007fd412d79781 g_object_unref (libgobject-2.0.so.0 + 0x1b781)
                                                 #2  0x00007fd40f06acec battery_device_remove_pix (libxfce4powermanager.so + 0x9cec)
                                                 #3  0x00007fd40f06b8f4 power_manager_button_update_device_icon_and_details (libxfce4powermanager.so + 0xa8f4)
                                                 #4  0x00007fd412d7461f g_closure_invoke (libgobject-2.0.so.0 + 0x1661f)
                                                 #5  0x00007fd412d86637 signal_emit_unlocked_R (libgobject-2.0.so.0 + 0x28637)
                                                 #6  0x00007fd412d8ce71 g_signal_emit_valist (libgobject-2.0.so.0 + 0x2ee71)
                                                 #7  0x00007fd412d8d41f g_signal_emit (libgobject-2.0.so.0 + 0x2f41f)
                                                 #8  0x00007fd412d78e24 g_object_dispatch_properties_changed (libgobject-2.0.so.0 + 0x1ae24)
                                                 #9  0x00007fd412d7aeda g_object_notify (libgobject-2.0.so.0 + 0x1ceda)
                                                 #10 0x00007fd412d7461f g_closure_invoke (libgobject-2.0.so.0 + 0x1661f)
                                                 #11 0x00007fd412d86637 signal_emit_unlocked_R (libgobject-2.0.so.0 + 0x28637)
                                                 #12 0x00007fd412d8ce71 g_signal_emit_valist (libgobject-2.0.so.0 + 0x2ee71)
                                                 #13 0x00007fd412d8d41f g_signal_emit (libgobject-2.0.so.0 + 0x2f41f)
                                                 #14 0x00007fd412d78e24 g_object_dispatch_properties_changed (libgobject-2.0.so.0 + 0x1ae24)
                                                 #15 0x00007fd412d7aeda g_object_notify (libgobject-2.0.so.0 + 0x1ceda)
                                                 #16 0x00007fd40efe99fc up_exported_device_proxy_g_properties_changed (libupower-glib.so.3 + 0x189fc)
                                                 #17 0x00007fd412d7461f g_closure_invoke (libgobject-2.0.so.0 + 0x1661f)
                                                 #18 0x00007fd412d8601c signal_emit_unlocked_R (libgobject-2.0.so.0 + 0x2801c)
                                                 #19 0x00007fd412d8ce71 g_signal_emit_valist (libgobject-2.0.so.0 + 0x2ee71)
                                                 #20 0x00007fd412d8d41f g_signal_emit (libgobject-2.0.so.0 + 0x2f41f)
                                                 #21 0x00007fd412ed78c5 on_properties_changed (libgio-2.0.so.0 + 0x11a8c5)
                                                 #22 0x00007fd412ec563b emit_signal_instance_in_idle_cb (libgio-2.0.so.0 + 0x10863b)
                                                 #23 0x00007fd412c5ed04 g_main_context_dispatch (libglib-2.0.so.0 + 0x56d04)
                                                 #24 0x00007fd412c5f0a8 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x570a8)
                                                 #25 0x00007fd412c5f393 g_main_loop_run (libglib-2.0.so.0 + 0x57393)
                                                 #26 0x00007fd413410375 gtk_main (libgtk-3.so.0 + 0x1fa375)
                                                 #27 0x0000000000404ae3 main (wrapper-2.0 + 0x4ae3)
                                                 #28 0x00007fd412a33237 __libc_start_call_main (libc.so.6 + 0x29237)
                                                 #29 0x00007fd412a332f5 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x292f5)
                                                 #30 0x0000000000404c81 _start (wrapper-2.0 + 0x4c81)
                                                 
                                                 Stack trace of thread 348719:
                                                 #0  0x00007fd412b065d9 __poll (libc.so.6 + 0xfc5d9)
                                                 #1  0x00007fd412c5f03e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5703e)
                                                 #2  0x00007fd412c5f393 g_main_loop_run (libglib-2.0.so.0 + 0x57393)
                                                 #3  0x00007fd412edb0f6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x11e0f6)
                                                 #4  0x00007fd412c8963d g_thread_proxy (libglib-2.0.so.0 + 0x8163d)
                                                 #5  0x00007fd412a8fff2 start_thread (libc.so.6 + 0x85ff2)
                                                 #6  0x00007fd412b12bfc __clone3 (libc.so.6 + 0x108bfc)
                                                 
                                                 Stack trace of thread 348717:
                                                 Module libgmodule-2.0.so.0 with build-id daa7fe6a681f09d1969aae8c6a45160f96847f9e
                                                 Module libgobject-2.0.so.0 with build-id db21389be3bf75d760f026f1d295ba4c1c68993a
                                                 Module libgio-2.0.so.0 with build-id 8690ecfc8843d8bc30680def255db6bf1aeb509d
                                                 Module libgdk_pixbuf-2.0.so.0 with build-id d04085875e05691ed78b70a8b2f39d0b57b243c3
                                                 Module libcairo.so.2 with build-id 3c21f196a573484b840ecd91a78b9fb79bc738fe
                                                 Module libgdk-3.so.0 with build-id abbdb8f739900069ab0dc179292331f98af8e37e
                                                 Module libgtk-3.so.0 with build-id cdb7c83a89cb61388ad185d76593819981c1937a
                                                 Module libxfce4panel-2.0.so.4 without build-id.
                                                 Module wrapper-2.0 without build-id.
                                                 Stack trace of thread 348707:
                                                 #0  0x00007fd41356502e gtk_widget_dispose (libgtk-3.so.0 + 0x34f02e)
                                                 #1  0x00007fd412d79781 g_object_unref (libgobject-2.0.so.0 + 0x1b781)
                                                 #2  0x00007fd40f06acec battery_device_remove_pix (libxfce4powermanager.so + 0x9cec)
                                                 #3  0x00007fd40f06b8f4 power_manager_button_update_device_icon_and_details (libxfce4powermanager.so + 0xa8f4)
                                                 #4  0x00007fd412d7461f g_closure_invoke (libgobject-2.0.so.0 + 0x1661f)
                                                 #5  0x00007fd412d86637 signal_emit_unlocked_R (libgobject-2.0.so.0 + 0x28637)
                                                 #6  0x00007fd412d8ce71 g_signal_emit_valist (libgobject-2.0.so.0 + 0x2ee71)
                                                 #7  0x00007fd412d8d41f g_signal_emit (libgobject-2.0.so.0 + 0x2f41f)
                                                 #8  0x00007fd412d78e24 g_object_dispatch_properties_changed (libgobject-2.0.so.0 + 0x1ae24)
                                                 #9  0x00007fd412d7aeda g_object_notify (libgobject-2.0.so.0 + 0x1ceda)
                                                 #10 0x00007fd412d7461f g_closure_invoke (libgobject-2.0.so.0 + 0x1661f)
                                                 #11 0x00007fd412d86637 signal_emit_unlocked_R (libgobject-2.0.so.0 + 0x28637)
                                                 #12 0x00007fd412d8ce71 g_signal_emit_valist (libgobject-2.0.so.0 + 0x2ee71)
                                                 #13 0x00007fd412d8d41f g_signal_emit (libgobject-2.0.so.0 + 0x2f41f)
                                                 #14 0x00007fd412d78e24 g_object_dispatch_properties_changed (libgobject-2.0.so.0 + 0x1ae24)
                                                 #15 0x00007fd412d7aeda g_object_notify (libgobject-2.0.so.0 + 0x1ceda)
                                                 #16 0x00007fd40efe99fc up_exported_device_proxy_g_properties_changed (libupower-glib.so.3 + 0x189fc)
                                                 #17 0x00007fd412d7461f g_closure_invoke (libgobject-2.0.so.0 + 0x1661f)
                                                 #18 0x00007fd412d8601c signal_emit_unlocked_R (libgobject-2.0.so.0 + 0x2801c)
                                                 #19 0x00007fd412d8ce71 g_signal_emit_valist (libgobject-2.0.so.0 + 0x2ee71)
                                                 #20 0x00007fd412d8d41f g_signal_emit (libgobject-2.0.so.0 + 0x2f41f)
                                                 #21 0x00007fd412ed78c5 on_properties_changed (libgio-2.0.so.0 + 0x11a8c5)
                                                 #22 0x00007fd412ec563b emit_signal_instance_in_idle_cb (libgio-2.0.so.0 + 0x10863b)
                                                 #23 0x00007fd412c5ed04 g_main_context_dispatch (libglib-2.0.so.0 + 0x56d04)
                                                 #24 0x00007fd412c5f0a8 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x570a8)
                                                 #25 0x00007fd412c5f393 g_main_loop_run (libglib-2.0.so.0 + 0x57393)
                                                 #26 0x00007fd413410375 gtk_main (libgtk-3.so.0 + 0x1fa375)
                                                 #27 0x0000000000404ae3 main (wrapper-2.0 + 0x4ae3)
                                                 #28 0x00007fd412a33237 __libc_start_call_main (libc.so.6 + 0x29237)
                                                 #29 0x00007fd412a332f5 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x292f5)
                                                 #30 0x0000000000404c81 _start (wrapper-2.0 + 0x4c81)
                                                 
                                                 Stack trace of thread 348719:
                                                 #0  0x00007fd412b065d9 __poll (libc.so.6 + 0xfc5d9)
                                                 #1  0x00007fd412c5f03e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5703e)
                                                 #2  0x00007fd412c5f393 g_main_loop_run (libglib-2.0.so.0 + 0x57393)
                                                 #3  0x00007fd412edb0f6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x11e0f6)
                                                 #4  0x00007fd412c8963d g_thread_proxy (libglib-2.0.so.0 + 0x8163d)
                                                 #5  0x00007fd412a8fff2 start_thread (libc.so.6 + 0x85ff2)
                                                 #6  0x00007fd412b12bfc __clone3 (libc.so.6 + 0x108bfc)
                                                 
                                                 Stack trace of thread 348717:
                                                 #0  0x00007fd412b065d9 __poll (libc.so.6 + 0xfc5d9)
                                                 #1  0x00007fd412c5f03e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5703e)
                                                 #2  0x00007fd412c5f15f g_main_context_iteration (libglib-2.0.so.0 + 0x5715f)
                                                 #3  0x00007fd412c5f1b1 glib_worker_main (libglib-2.0.so.0 + 0x571b1)
                                                 #4  0x00007fd412c8963d g_thread_proxy (libglib-2.0.so.0 + 0x8163d)
                                                 #5  0x00007fd412a8fff2 start_thread (libc.so.6 + 0x85ff2)
                                                 #6  0x00007fd412b12bfc __clone3 (libc.so.6 + 0x108bfc)
                                                 ELF object binary architecture: AMD x86-64
```

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.60, NixOS, 22.05 (Quokka), 22.05.2590.9a91318fffe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187864

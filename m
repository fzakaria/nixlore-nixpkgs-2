From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser: Process xxx (QtWebEngineProc) of user xxx dumped core.
Date: Sun, 04 Dec 2022 21:49:50 +0000
Message-ID: <204541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204541
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I close a qutebrowser window, I get coredump messages in my systemd journal.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Install and run `qutebrowser`
2. Close/exit qutebrowser.

### Expected behavior

I expected to be able to close qutebrowser windows without getting coredumps.

### Screenshots
```
U Sun Dec  4 10:59:23 2022 p2 systemd-coredump@1-25749-0.service systemd-coredump[25750]: Process 25726 (QtWebEngineProc) of user 1000 dumped core.

Module linux-vdso.so.1 with build-id 7465727df60d310f77ade3692f2b5b7193269e56
Module libspa-audioconvert.so without build-id.
Module libpipewire-module-session-manager.so without build-id.
Module libpipewire-module-metadata.so without build-id.
Module libpipewire-module-adapter.so without build-id.
Module libpipewire-module-client-device.so without build-id.
Module libpipewire-module-client-node.so without build-id.
Module libpipewire-module-protocol-native.so without build-id.
Module libpipewire-module-rt.so without build-id.
Module libspa-dbus.so without build-id.
Module libspa-journal.so without build-id.
Module libspa-support.so without build-id.
Module libpipewire-0.3.so.0 without build-id.
Module libasound_module_pcm_pipewire.so without build-id.
Module libnvidia-glcore.so.520.56.06 with build-id b5e8446f41653b373f33acb52a71eba82b133d52
Module libnvidia-tls.so.520.56.06 with build-id 923c587d22039c45235d942668af2db11204a200
Module libnvidia-glsi.so.520.56.06 with build-id 3a9139abd662306e3c750492e0c0fa98d3348b8c
Module libGLX_nvidia.so.0 with build-id 2a8c63baf3f20fe2cc3b56a199a54cac93594c4b
Module libgomp.so.1 without build-id.
Module libcap.so.2 without build-id.
Module libpcre.so.1 without build-id.
Module libblkid.so.1 with build-id 815fe497c371d8cd4fadb3a89ebec4e6eadd2ebd
Module libgmp.so.10 without build-id.
Module libhogweed.so.6 without build-id.
Module libnettle.so.8 without build-id.
Module libtasn1.so.6 without build-id.
Module libunistring.so.2 without build-id.
Module libidn2.so.0 without build-id.
Module libp11-kit.so.0 without build-id.
Module libnuma.so.1 without build-id.
Module libmvec.so.1 with build-id c84361186db647df0f077fd234de687bf8dcad9d
Module libogg.so.0 without build-id.
Module libsoxr.so.0 without build-id.
Module libkeyutils.so.1 without build-id.
Module libkrb5support.so.0 without build-id.
Module libcom_err.so.3 without build-id.
Module libk5crypto.so.3 without build-id.
Module libkrb5.so.3 without build-id.
Module libsystemd.so.0 without build-id.
Module libXdmcp.so.6 without build-id.
Module libXau.so.6 without build-id.
Module libffi.so.8 without build-id.
Module libselinux.so.1 without build-id.
Module libmount.so.1 with build-id c156b713bf6c805f448a2ae24955d6dd50b1a9f7
Module libgmodule-2.0.so.0 with build-id 27c70f13f297ced4f6dfd5cca6397aa6fbdb7f8c
Module libXi.so.6 without build-id.
Module libdrm.so.2 without build-id.
Module libvdpau.so.1 without build-id.
Module libva-drm.so.2 without build-id.
Module libssh.so.4 without build-id.
Module libsrt.so.1.5 without build-id.
Module libgnutls.so.30 without build-id.
Module libbz2.so.1 without build-id.
Module libva.so.2 without build-id.
Module libxvidcore.so.4 without build-id.
Module libx265.so.199 without build-id.
Module libx264.so.163 without build-id.
Module libvorbisenc.so.2 without build-id.
Module libvorbis.so.0 without build-id.
Module libtheoradec.so.1 without build-id.
Module libtheoraenc.so.1 without build-id.
Module libspeex.so.1 without build-id.
Module libmp3lame.so.0 without build-id.
Module libdav1d.so.6 without build-id.
Module liblzma.so.5 without build-id.
Module libswresample.so.3 without build-id.
Module libpcre2-8.so.0 without build-id.
Module libgraphite2.so.3 without build-id.
Module libcrypto.so.3 with build-id 5ba9c3862d2fed33339255247444fc34d53cb4cc
Module libssl.so.3 with build-id 46c077175f93159c72c2b94bc0d99e424d0a3943
Module libgssapi_krb5.so.2 without build-id.
Module libminizip.so.1 without build-id.
Module libsnappy.so.1 without build-id.
Module libasound.so.2 without build-id.
Module libpci.so.3 without build-id.
Module libdbus-1.so.3 without build-id.
Module libxkbcommon.so.0 without build-id.
Module libxcb.so.1 without build-id.
Module libX11-xcb.so.1 without build-id.
Module libharfbuzz-subset.so.0 without build-id.
Module libfontconfig.so.1 without build-id.
Module libexpat.so.1 without build-id.
Module libfreetype.so.6 without build-id.
Module libwebp.so.7 without build-id.
Module libwebpdemux.so.2 without build-id.
Module libwebpmux.so.3 without build-id.
Module libgobject-2.0.so.0 with build-id b3d62f0a98dd7c3bd09dc9d71311536426f209e6
Module libgio-2.0.so.0 with build-id 642d5088835bfc4c9c5f2ea43ef46563acac7392
Module libXtst.so.6 without build-id.
Module libXrandr.so.2 without build-id.
Module libXrender.so.1 without build-id.
Module libXfixes.so.3 without build-id.
Module libXdamage.so.1 without build-id.
Module libXcomposite.so.1 without build-id.
Module libvpx.so.7 without build-id.
Module libavutil.so.56 without build-id.
Module libavformat.so.58 without build-id.
Module libavcodec.so.58 without build-id.
Module libopus.so.0 without build-id.
Module libjpeg.so.62 without build-id.
Module libresolv.so.2 with build-id 88f3bb8423742b08f89ecabb2800b03d17d06e6c
Module libevent-2.1.so.7 without build-id.
Module libnspr4.so without build-id.
Module libplc4.so without build-id.
Module libplds4.so without build-id.
Module libnssutil3.so without build-id.
Module libnss3.so without build-id.
Module libsmime3.so without build-id.
Module librt.so.1 with build-id 7c9aae26f0646a27bf0f7c49c914b3258c5fa43e
Module libdl.so.2 with build-id 67c430223def0be24c4ae1a4c3985f26566b8831
Module libGLdispatch.so.0 without build-id.
Module libXext.so.6 without build-id.
Module libX11.so.6 without build-id.
Module libGLX.so.0 without build-id.
Module ld-linux-x86-64.so.2 with build-id db50353a26600bb848b9a5541b1506e0a24cb34b
Module libglib-2.0.so.0 with build-id 522716a104c0328adf9cf62159b6cc0cfd89708f
Module libgthread-2.0.so.0 with build-id 73fff923aafa16b9b88d19b2f67c15f9af064800
Module libzstd.so.1 without build-id.
Module libpcre2-16.so.0 without build-id.
Module libicudata.so.72 without build-id.
Module libicuuc.so.72 without build-id.
Module libicui18n.so.72 without build-id.
Module libharfbuzz.so.0 without build-id.
Module libz.so.1 without build-id.
Module libpng16.so.16 without build-id.
Module libc.so.6 with build-id 2bb226bc600b443958c7566207d0d02f8345e6ea
Module libpthread.so.0 with build-id 85431f01160c3de171d3baeb3f8cf1c9578dc441
Module libgcc_s.so.1 without build-id.
Module libm.so.6 with build-id b8454b40db819599169f3a948939aed4b3fc7f82
Module libstdc++.so.6 without build-id.
Module libQt5Positioning.so.5 without build-id.
Module libQt5Network.so.5 without build-id.
Module libQt5Qml.so.5 without build-id.
Module libQt5WebChannel.so.5 without build-id.
Module libQt5QmlModels.so.5 without build-id.
Module libQt5Quick.so.5 without build-id.
Module libQt5WebEngineCore.so.5 with build-id d573896423749df077cdaad4c330f64cec6a9c1a
Module libGL.so.1 without build-id.
Module libQt5Core.so.5 without build-id.
Module libQt5Gui.so.5 without build-id.
Module QtWebEngineProcess without build-id.
Stack trace of thread 25726:
#0  0x00007fb6cf68abc7 __pthread_kill_implementation (libc.so.6 + 0x8abc7)
#1  0x00007fb6cf63db46 raise (libc.so.6 + 0x3db46)
#2  0x00007fb6cf6284b5 abort (libc.so.6 + 0x284b5)
#3  0x00007fb6cfaa996a _ZN9__gnu_cxx27__verbose_terminate_handlerEv.cold (libstdc++.so.6 + 0xa996a)
#4  0x00007fb6cfab4f9a _ZN10__cxxabiv111__terminateEPFvvE (libstdc++.so.6 + 0xb4f9a)
#5  0x00007fb6cfab5005 _ZSt9terminatev (libstdc++.so.6 + 0xb5005)
#6  0x00007fb6cfab5258 __cxa_throw (libstdc++.so.6 + 0xb5258)
#7  0x00007fb6cfaac1d1 _ZSt19__throw_logic_errorPKc (libstdc++.so.6 + 0xac1d1)
#8  0x00007fb6d1be2f2c n/a (libQt5WebEngineCore.so.5 + 0x11e2f2c)
#9  0x00007fb6d1be3247 n/a (libQt5WebEngineCore.so.5 + 0x11e3247)
#10 0x00007fb6d1be11af n/a (libQt5WebEngineCore.so.5 + 0x11e11af)
#11 0x00007fb6d1bd7651 n/a (libQt5WebEngineCore.so.5 + 0x11d7651)
#12 0x00007fb6d35fd623 n/a (libQt5WebEngineCore.so.5 + 0x2bfd623)
#13 0x00007fb6d35c7aa7 n/a (libQt5WebEngineCore.so.5 + 0x2bc7aa7)
#14 0x00007fb6d35dd412 n/a (libQt5WebEngineCore.so.5 + 0x2bdd412)
#15 0x00007fb6d35dd87c n/a (libQt5WebEngineCore.so.5 + 0x2bdd87c)
#16 0x00007fb6d358cf36 n/a (libQt5WebEngineCore.so.5 + 0x2b8cf36)
#17 0x00007fb6d35dac55 n/a (libQt5WebEngineCore.so.5 + 0x2bdac55)
#18 0x00007fb6d35b2976 n/a (libQt5WebEngineCore.so.5 + 0x2bb2976)
#19 0x00007fb6d303e743 n/a (libQt5WebEngineCore.so.5 + 0x263e743)
#20 0x00007fb6d3039821 n/a (libQt5WebEngineCore.so.5 + 0x2639821)
#21 0x00007fb6d3037420 n/a (libQt5WebEngineCore.so.5 + 0x2637420)
#22 0x00007fb6d30377d2 n/a (libQt5WebEngineCore.so.5 + 0x26377d2)
#23 0x00007fb6d1463811 _ZN15QtWebEngineCore11processMainEiPPKc (libQt5WebEngineCore.so.5 + 0xa63811)
#24 0x00000000004011b5 n/a (QtWebEngineProcess + 0x11b5)
#25 0x00007fb6cf62924e __libc_start_call_main (libc.so.6 + 0x2924e)
#26 0x00007fb6cf629309 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x29309)
#27 0x0000000000401235 n/a (QtWebEngineProcess + 0x1235)

Stack trace of thread 25727:
#0  0x00007fb6cf70f237 epoll_wait (libc.so.6 + 0x10f237)
#1  0x00007fb6cf054756 epoll_dispatch (libevent-2.1.so.7 + 0x2c756)
#2  0x00007fb6cf04a841 event_base_loop (libevent-2.1.so.7 + 0x22841)
#3  0x00007fb6d36286a8 n/a (libQt5WebEngineCore.so.5 + 0x2c286a8)
#4  0x00007fb6d35dac55 n/a (libQt5WebEngineCore.so.5 + 0x2bdac55)
#5  0x00007fb6d35b2976 n/a (libQt5WebEngineCore.so.5 + 0x2bb2976)
#6  0x00007fb6d35ea48d n/a (libQt5WebEngineCore.so.5 + 0x2bea48d)
#7  0x00007fb6d35fa368 n/a (libQt5WebEngineCore.so.5 + 0x2bfa368)
#8  0x00007fb6d3618b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
#9  0x00007fb6cf688e86 start_thread (libc.so.6 + 0x88e86)
#10 0x00007fb6cf70fc60 __clone3 (libc.so.6 + 0x10fc60)

Stack trace of thread 25729:
#0  0x00007fb6cf70f237 epoll_wait (libc.so.6 + 0x10f237)
#1  0x00007fb6cf054756 epoll_dispatch (libevent-2.1.so.7 + 0x2c756)
#2  0x00007fb6cf04a841 event_base_loop (libevent-2.1.so.7 + 0x22841)
#3  0x00007fb6d36286d7 n/a (libQt5WebEngineCore.so.5 + 0x2c286d7)
#4  0x00007fb6d35dac55 n/a (libQt5WebEngineCore.so.5 + 0x2bdac55)
#5  0x00007fb6d35b2976 n/a (libQt5WebEngineCore.so.5 + 0x2bb2976)
#6  0x00007fb6d35fa22a n/a (libQt5WebEngineCore.so.5 + 0x2bfa22a)
#7  0x00007fb6d3618b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
#8  0x00007fb6cf688e86 start_thread (libc.so.6 + 0x88e86)
#9  0x00007fb6cf70fc60 __clone3 (libc.so.6 + 0x10fc60)

Stack trace of thread 25731:
#0  0x00007fb6cf70f237 epoll_wait (libc.so.6 + 0x10f237)
#1  0x00007fb6c7760520 impl_pollfd_wait (libspa-support.so + 0x15520)
#2  0x00007fb6c7753d4b loop_iterate (libspa-support.so + 0x8d4b)
#3  0x00007fb6c735ff94 do_loop (libpipewire-0.3.so.0 + 0x46f94)
#4  0x00007fb6cf688e86 start_thread (libc.so.6 + 0x88e86)
#5  0x00007fb6cf70fc60 __clone3 (libc.so.6 + 0x10fc60)

Stack trace of thread 25728:
#0  0x00007fb6cf6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
#1  0x00007fb6cf688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
#2  0x00007fb6d3615d96 n/a (libQt5WebEngineCore.so.5 + 0x2c15d96)
#3  0x00007fb6d361673f n/a (libQt5WebEngineCore.so.5 + 0x2c1673f)
#4  0x00007fb6d35ea732 n/a (libQt5WebEngineCore.so.5 + 0x2bea732)
#5  0x00007fb6d35ee83d n/a (libQt5WebEngineCore.so.5 + 0x2bee83d)
#6  0x00007fb6d35eed2d n/a (libQt5WebEngineCore.so.5 + 0x2beed2d)
#7  0x00007fb6d3618b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
#8  0x00007fb6cf688e86 start_thread (libc.so.6 + 0x88e86)
#9  0x00007fb6cf70fc60 __clone3 (libc.so.6 + 0x10fc60)

Stack trace of thread 25730:
#0  0x00007fb6cf6857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
#1  0x00007fb6cf688524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
#2  0x00007fb6d3615d96 n/a (libQt5WebEngineCore.so.5 + 0x2c15d96)
#3  0x00007fb6d361673f n/a (libQt5WebEngineCore.so.5 + 0x2c1673f)
#4  0x00007fb6d35ea732 n/a (libQt5WebEngineCore.so.5 + 0x2bea732)
#5  0x00007fb6d35ee5ea n/a (libQt5WebEngineCore.so.5 + 0x2bee5ea)
#6  0x00007fb6d35eed2d n/a (libQt5WebEngineCore.so.5 + 0x2beed2d)
#7  0x00007fb6d3618b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
#8  0x00007fb6cf688e86 start_thread (libc.so.6 + 0x88e86)
#9  0x00007fb6cf70fc60 __clone3 (libc.so.6 + 0x10fc60)

Stack trace of thread 25737:
#0  0x00007fb6cf70f237 epoll_wait (libc.so.6 + 0x10f237)
#1  0x00007fb6c7760520 impl_pollfd_wait (libspa-support.so + 0x15520)
#2  0x00007fb6c7753d4b loop_iterate (libspa-support.so + 0x8d4b)
#3  0x00007fb6c73b42c2 do_loop (libpipewire-0.3.so.0 + 0x9b2c2)
#4  0x00007fb6cf688e86 start_thread (libc.so.6 + 0x88e86)
#5  0x00007fb6cf70fc60 __clone3 (libc.so.6 + 0x10fc60)

Stack trace of thread 25735:
#0  0x00007fb6cf70f237 epoll_wait (libc.so.6 + 0x10f237)
#1  0x00007fb6c7760520 impl_pollfd_wait (libspa-support.so + 0x15520)
#2  0x00007fb6c7753d4b loop_iterate (libspa-support.so + 0x8d4b)
#3  0x00007fb6c735ff94 do_loop (libpipewire-0.3.so.0 + 0x46f94)
#4  0x00007fb6cf688e86 start_thread (libc.so.6 + 0x88e86)
#5  0x00007fb6cf70fc60 __clone3 (libc.so.6 + 0x10fc60)

Stack trace of thread 25733:
#0  0x00007fb6cf70f237 epoll_wait (libc.so.6 + 0x10f237)
#1  0x00007fb6c7760520 impl_pollfd_wait (libspa-support.so + 0x15520)
#2  0x00007fb6c7753d4b loop_iterate (libspa-support.so + 0x8d4b)
#3  0x00007fb6c73b42c2 do_loop (libpipewire-0.3.so.0 + 0x9b2c2)
#4  0x00007fb6cf688e86 start_thread (libc.so.6 + 0x88e86)
#5  0x00007fb6cf70fc60 __clone3 (libc.so.6 + 0x10fc60)
ELF object binary architecture: AMD x86-64
```
### Additional context

- Qutebrowser is built with the Qt5 WebEngine, which is the default. I also tried `qutebrowser-qt6` and that also coredumped similarly.
- There's nothing visual which happens when the coredump occurs; Other qutebrowser windows continue operating normally.

Output of qutebrowser `:version` command:
```
qutebrowser v2.5.2
Git commit: 
Backend: QtWebEngine 5.15.11, based on Chromium 87.0.4280.144
Qt: 5.15.7

CPython: 3.10.8
PyQt: 5.15.7

sip: 6.6.2
colorama: no
jinja2: 3.1.2
pygments: 2.13.0
yaml: 6.0
adblock: 0.6.0
PyQt5.QtWebEngineWidgets: yes
PyQt5.QtWebEngine: 5.15.4
PyQt5.QtWebKitWidgets: no
pdf.js: 2.14.305 (/nix/store/9jbpp3148y5vhykmq0rmdwlpk7xq7ng8-source/build/pdf.js)
sqlite: 3.39.4
QtNetwork SSL: OpenSSL 3.0.7 1 Nov 2022

Style: Kvantum::Style
Platform plugin: xcb
OpenGL: NVIDIA Corporation, 4.6.0 NVIDIA 520.56.06
Platform: Linux-6.0.10-x86_64-with-glibc2.35, 64bit
Linux distribution: NixOS 23.05 (Stoat) (nixos)
Frozen: False
Imported from /nix/store/cykz6fvdp0vsgmxyc26wlqww6m9j43k0-qutebrowser-2.5.2/lib/python3.10/site-packages/qutebrowser
Using Python from /nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/bin/python3
Qt library executable path: /nix/store/qrd2nnpw3rj0ll9xkr06vzs1j87xibsn-qtbase-5.15.7/libexec, data path: /nix/store/qrd2nnpw3rj0ll9xkr06vzs1j87xibsn-qtbase-5.15.7

Paths:
cache: /home/emmanuel/.cache/qutebrowser
config: /home/emmanuel/.config/qutebrowser
data: /home/emmanuel/.local/share/qutebrowser
runtime: /run/user/1000/qutebrowser
system data: /nix/store/cykz6fvdp0vsgmxyc26wlqww6m9j43k0-qutebrowser-2.5.2/share/qutebrowser

Autoconfig loaded: yes
Config.py: /home/emmanuel/.config/qutebrowser/config.py has been loaded
```
### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10, NixOS, 23.05 (Stoat), 23.05.20221201.6edf855`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/store/7rdnragvy8f5ncfhpnvh7k71xi80137c-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204541

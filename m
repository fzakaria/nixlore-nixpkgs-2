From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epiphany: 42.0 -> 42.1
Date: Wed, 13 Apr 2022 05:05:35 +0000
Message-ID: <168444.r940411928@nixpkgs.nixlore.dev>
In-Reply-To: <168444@nixpkgs.nixlore.dev>
References: <168444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168444#pullrequestreview-940411928
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Change looks good

Builds

Does not start for me
```
[nix-shell:~/.cache/nixpkgs-review/pr-168444]$ results/epiphany/bin/epiphany 

(epiphany:22048): GLib-GIO-ERROR **: 06:56:04.470: Settings schema 'org.gnome.Epiphany' does not contain a key named 'search-engine-providers'
Trace/breakpoint trap (core dumped)
```
  show full trace```
[root@gaming:~]# coredumpctl gdb 
           PID: 23311 (.epiphany-wrapp)
           UID: 1000 (davidak)
           GID: 100 (users)
        Signal: 5 (TRAP)
     Timestamp: Wed 2022-04-13 07:02:49 CEST (4min 2s ago)
  Command Line: results/epiphany/bin/epiphany
    Executable: /nix/store/sbp0678f7g6nipxcwm6zwyinih84k8b1-epiphany-42.1/bin/.epiphany-wrapped
 Control Group: /user.slice/user-1000.slice/session-2.scope
          Unit: session-2.scope
         Slice: user-1000.slice
       Session: 2
     Owner UID: 1000 (davidak)
       Boot ID: a467bb08d1f24c6e9a56f90fdcdfaff5
    Machine ID: 7adea793c51646eb9781f0a4f62322d6
      Hostname: gaming
       Storage: /var/lib/systemd/coredump/core.\x2eepiphany-wrapp.1000.a467bb08d1f24c6e9a56f90fdcdfaff5.23311.1649826169000000.zst (present)
     Disk Size: 2.2M
       Message: Process 23311 (.epiphany-wrapp) of user 1000 dumped core.
                
                Found module linux-vdso.so.1 with build-id: c4d30ba911b272fb7675b35c69a17d8b8c89888b
                Found module libgvfscommon.so without build-id.
                Found module libgvfsdbus.so without build-id.
                Found module libdconfsettings.so without build-id.
                Found module libudev.so.1 without build-id.
                Found module libuuid.so.1 with build-id: 5e3c36f16c9a47e9311eb52ca3becf4a885cda3c
                Found module libelf.so.1 with build-id: 12c4025a838e8117efb1527f43436808e341ac9a
                Found module libattr.so.1 without build-id.
                Found module libgudev-1.0.so.0 without build-id.
                Found module libevdev.so.2 without build-id.
                Found module libICE.so.6 without build-id.
                Found module libSM.so.6 without build-id.
                Found module libaspell.so.15 without build-id.
                Found module libX11-xcb.so.1 without build-id.
                Found module liborc-0.4.so.0 without build-id.
                Found module libdw.so.1 with build-id: 675a14814cfe4aa983366d6c079c600d1b3b3c66
                Found module libunwind.so.8 without build-id.
                Found module libwoff2common.so.1.0.2 without build-id.
                Found module libcap.so.2 without build-id.
                Found module liblz4.so.1 without build-id.
                Found module libbrotlicommon.so.1 without build-id.
                Found module libidn2.so.0 without build-id.
                Found module libunistring.so.2 without build-id.
                Found module libGLX.so.0 without build-id.
                Found module libXdmcp.so.6 without build-id.
                Found module libXau.so.6 without build-id.
                Found module libGLdispatch.so.0 without build-id.
                Found module libdatrie.so.1 without build-id.
                Found module libblkid.so.1 with build-id: 61b22bf07a841dc9ed49f9765bc91e0e71267f7e
                Found module libatspi.so.0 without build-id.
                Found module libdbus-1.so.3 without build-id.
                Found module libexpat.so.1 without build-id.
                Found module libgraphite2.so.3 without build-id.
                Found module libbz2.so.1 without build-id.
                Found module libzstd.so.1 without build-id.
                Found module liblzma.so.5 without build-id.
                Found module libacl.so.1 without build-id.
                Found module libcrypto.so.1.1 with build-id: 045c7bcdb176312d33bff1324d3a567655b4da20
                Found module libp11-kit.so.0 without build-id.
                Found module libgck-1.so.0 without build-id.
                Found module libgcc_s.so.1 without build-id.
                Found module libstdc++.so.6 without build-id.
                Found module libseccomp.so.2 without build-id.
                Found module libmanette-0.2.so.0 without build-id.
                Found module libwayland-server.so.0 with build-id: 611748fd13b52d47ec0537600e836dc3414879f5
                Found module libXt.so.6 without build-id.
                Found module libXdamage.so.1 without build-id.
                Found module libtasn1.so.6 without build-id.
                Found module libenchant-2.so.2 without build-id.
                Found module libwebp.so.7 without build-id.
                Found module libwebpdemux.so.2 without build-id.
                Found module libopenjp2.so.7 without build-id.
                Found module libgstfft-1.0.so.0 without build-id.
                Found module libgstgl-1.0.so.0 without build-id.
                Found module libgstvideo-1.0.so.0 without build-id.
                Found module libgsttag-1.0.so.0 without build-id.
                Found module libgstaudio-1.0.so.0 without build-id.
                Found module libgstpbutils-1.0.so.0 without build-id.
                Found module libgstreamer-1.0.so.0 without build-id.
                Found module libgstbase-1.0.so.0 without build-id.
                Found module libgstapp-1.0.so.0 without build-id.
                Found module libgpg-error.so.0 without build-id.
                Found module libgcrypt.so.20 without build-id.
                Found module libharfbuzz-icu.so.0 without build-id.
                Found module libwoff2dec.so.1.0.2 without build-id.
                Found module liblcms2.so.2 without build-id.
                Found module libGLESv2.so.2 without build-id.
                Found module libxslt.so.1 without build-id.
                Found module libsystemd.so.0 without build-id.
                Found module libicuuc.so.70 without build-id.
                Found module libicui18n.so.70 without build-id.
                Found module libicudata.so.70 without build-id.
                Found module libnotify.so.4 without build-id.
                Found module libatomic.so.1 without build-id.
                Found module libbrotlidec.so.1 without build-id.
                Found module libpsl.so.5 without build-id.
                Found module libjpeg.so.62 without build-id.
                Found module libpthread.so.0 with build-id: 7e1bb32908f70cf0fc00d66c983160c7b115f188
                Found module librt.so.1 with build-id: f610c78fef64474570c8ba2b5c00427c340d1e84
                Found module libGL.so.1 without build-id.
                Found module libXrender.so.1 without build-id.
                Found module libxcb-render.so.0 without build-id.
                Found module libxcb.so.1 without build-id.
                Found module libxcb-shm.so.0 without build-id.
                Found module libpng16.so.16 without build-id.
                Found module libdl.so.2 with build-id: c06f3da244980c9a6e8e2a1e4d8990a085103471
                Found module libEGL.so.1 without build-id.
                Found module libfreetype.so.6 without build-id.
                Found module libpixman-1.so.0 with build-id: e543e4db693226a37e0c1af6b6ee9224c1b47b63
                Found module libthai.so.0 without build-id.
                Found module libXinerama.so.1 without build-id.
                Found module libXrandr.so.2 without build-id.
                Found module libXcomposite.so.1 without build-id.
                Found module libXcursor.so.1 without build-id.
                Found module libXext.so.6 without build-id.
                Found module libwayland-egl.so.1 with build-id: a13b79b32a09a96f5df69cc5acadbfda6a509b0f
                Found module libwayland-cursor.so.0 with build-id: 524fd5133c3a6674f347e2c4aa584acc511fcbde
                Found module libwayland-client.so.0 with build-id: 45e2076feb37f91b15990758f811e5e0338a2fb3
                Found module libxkbcommon.so.0 without build-id.
                Found module libnettle.so.8 without build-id.
                Found module libhogweed.so.6 without build-id.
                Found module libgmp.so.10 without build-id.
                Found module libsecret-1.so.0 without build-id.
                Found module ld-linux-x86-64.so.2 with build-id: 30c57076927b082f79b8e0307c2ade477e78866b
                Found module libpcre.so.1 without build-id.
                Found module libffi.so.8 without build-id.
                Found module libselinux.so.1 without build-id.
                Found module libmount.so.1 with build-id: f09895bf7359bf6b31be1dd2d8b7f0cc54a78ed7
                Found module libz.so.1 without build-id.
                Found module libXfixes.so.3 without build-id.
                Found module libtracker-sparql-3.0.so.0 without build-id.
                Found module libatk-bridge-2.0.so.0 without build-id.
                Found module libX11.so.6 without build-id.
                Found module libXi.so.6 without build-id.
                Found module libepoxy.so.0 without build-id.
                Found module libcairo-gobject.so.2 with build-id: 05c4ef277157c7284df9fef6c182cea2d364822a
                Found module libfribidi.so.0 without build-id.
                Found module libfontconfig.so.1 without build-id.
                Found module libpangoft2-1.0.so.0 without build-id.
                Found module libharfbuzz.so.0 without build-id.
                Found module libpangocairo-1.0.so.0 without build-id.
                Found module libgmodule-2.0.so.0 with build-id: 4080e7e72c752ae8ab4331f44f085a685a744094
                Found module libsqlite3.so.0 with build-id: 6ad9ac43fd4fcec64b7b6dfebe021eef03f898ca
                Found module libportal.so.1 without build-id.
                Found module libportal-gtk3.so.1 without build-id.
                Found module libarchive.so.13 without build-id.
                Found module libgcr-base-3.so.1 without build-id.
                Found module libgcr-ui-3.so.1 without build-id.
                Found module libhandy-1.so.0 without build-id.
                Found module libjavascriptcoregtk-4.0.so.18 with build-id: 1090da48a42f421b52721c4c2aa03cc8eb225955
                Found module libwebkit2gtk-4.0.so.37 with build-id: 5fa36d5f6264c2e97a72fce11d552178329d0bd4
                Found module libm.so.6 with build-id: bb1ad44ec0afbc9acf56402168c25a629dfd7adb
                Found module libsoup-2.4.so.1 without build-id.
                Found module libjson-glib-1.0.so.0 without build-id.
                Found module libgdk_pixbuf-2.0.so.0 with build-id: 2479465a0d6b9071753c6883b013ed7283db85e8
                Found module libcairo.so.2 with build-id: c2905b7a90de8e2d0df5cf44e3efead78eb4e607
                Found module libatk-1.0.so.0 without build-id.
                Found module libpango-1.0.so.0 without build-id.
                Found module libgdk-3.so.0 with build-id: aec011cbef7b06ae5e37135e4742f9f0ae4285ed
                Found module libdazzle-1.0.so.0 without build-id.
                Found module libephysync.so without build-id.
                Found module libc.so.6 with build-id: b2073195a02092e5988e0c88ddbe22da749f69ac
                Found module libxml2.so.2 without build-id.
                Found module libglib-2.0.so.0 with build-id: 24d88f2adb3db24c34f9ad621f772b856c7d4a11
                Found module libgobject-2.0.so.0 with build-id: 00e12bb4b861118cda92b66a299d308a69360f3b
                Found module libgio-2.0.so.0 with build-id: a68fb56a72583f7f51403d6ef1e485a4a72a7ced
                Found module libgtk-3.so.0 with build-id: 0af3db8336812ba0d6360bad8de517c02a49d1b8
                Found module libephymisc.so without build-id.
                Found module libephymain.so without build-id.
                Found module .epiphany-wrapped without build-id.
                Stack trace of thread 23311:
                #0  0x00007f7d3a300f27 g_log_structured_array (libglib-2.0.so.0 + 0x5df27)
                #1  0x00007f7d3a301335 g_log_default_handler (libglib-2.0.so.0 + 0x5e335)
                #2  0x00007f7d3ae07728 trap_handler (libephymisc.so + 0x19728)
                #3  0x00007f7d3a30157e g_logv (libglib-2.0.so.0 + 0x5e57e)
                #4  0x00007f7d3a30182f g_log (libglib-2.0.so.0 + 0x5e82f)
                #5  0x00007f7d3a533d29 g_settings_schema_get_value (libgio-2.0.so.0 + 0xf6d29)
                #6  0x00007f7d3a53437c g_settings_schema_key_init (libgio-2.0.so.0 + 0xf737c)
                #7  0x00007f7d3a5383f5 g_settings_get_value (libgio-2.0.so.0 + 0xfb3f5)
                #8  0x00007f7d3a538f5b g_settings_get (libgio-2.0.so.0 + 0xfbf5b)
                #9  0x00007f7d3ae0d17e load_search_engines_from_settings (libephymisc.so + 0x1f17e)
                #10 0x00007f7d3a415f5a g_type_create_instance (libgobject-2.0.so.0 + 0x36f5a)
                #11 0x00007f7d3a3facbd g_object_new_internal (libgobject-2.0.so.0 + 0x1bcbd)
                #12 0x00007f7d3a3fc27d g_object_new_with_properties (libgobject-2.0.so.0 + 0x1d27d)
                #13 0x00007f7d3a3fcc31 g_object_new (libgobject-2.0.so.0 + 0x1dc31)
                #14 0x00007f7d3ae0ccf2 ephy_search_engine_manager_new (libephymisc.so + 0x1ecf2)
                #15 0x00007f7d3aecad25 ephy_embed_shell_get_search_engine_manager (libephymain.so + 0x90d25)
                #16 0x00007f7d3ae955b9 ephy_location_controller_init (libephymain.so + 0x5b5b9)
                #17 0x00007f7d3a415f5a g_type_create_instance (libgobject-2.0.so.0 + 0x36f5a)
                #18 0x00007f7d3a3facbd g_object_new_internal (libgobject-2.0.so.0 + 0x1bcbd)
                #19 0x00007f7d3a3fc6d8 g_object_new_valist (libgobject-2.0.so.0 + 0x1d6d8)
                #20 0x00007f7d3a3fcc09 g_object_new (libgobject-2.0.so.0 + 0x1dc09)
                #21 0x00007f7d3aea7a33 ephy_window_constructed (libephymain.so + 0x6da33)
                #22 0x00007f7d3a3fadaf g_object_new_internal (libgobject-2.0.so.0 + 0x1bdaf)
                #23 0x00007f7d3a3fc6d8 g_object_new_valist (libgobject-2.0.so.0 + 0x1d6d8)
                #24 0x00007f7d3a3fcc09 g_object_new (libgobject-2.0.so.0 + 0x1dc09)
                #25 0x00007f7d3aea9531 ephy_window_new (libephymain.so + 0x6f531)
                #26 0x00007f7d3ae998e5 session_start_element (libephymain.so + 0x5f8e5)
                #27 0x00007f7d3a2fd6c1 emit_start_element (libglib-2.0.so.0 + 0x5a6c1)
                #28 0x00007f7d3a2fea10 g_markup_parse_context_parse (libglib-2.0.so.0 + 0x5ba10)
                #29 0x00007f7d3ae9b5d0 load_stream_read_cb (libephymain.so + 0x615d0)
                #30 0x00007f7d3a4be33b async_ready_callback_wrapper (libgio-2.0.so.0 + 0x8133b)
                #31 0x00007f7d3a4f1b53 g_task_return_now (libgio-2.0.so.0 + 0xb4b53)
                #32 0x00007f7d3a4f1b89 complete_in_idle_cb (libgio-2.0.so.0 + 0xb4b89)
                #33 0x00007f7d3a2f9d3f g_main_context_dispatch (libglib-2.0.so.0 + 0x56d3f)
                #34 0x00007f7d3a2fa0e8 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x570e8)
                #35 0x00007f7d3a2fa19f g_main_context_iteration (libglib-2.0.so.0 + 0x5719f)
                #36 0x00007f7d3a51f605 g_application_run (libgio-2.0.so.0 + 0xe2605)
                #37 0x0000000000403bdf main (.epiphany-wrapped + 0x3bdf)
                #38 0x00007f7d39f631d7 __libc_start_call_main (libc.so.6 + 0x2d1d7)
                #39 0x00007f7d39f63297 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2d297)
                #40 0x0000000000403eb1 _start (.epiphany-wrapped + 0x3eb1)
                
                Stack trace of thread 23317:
                #0  0x00007f7d3a035f89 __poll (libc.so.6 + 0xfff89)
                #1  0x00007f7d3a2fa07e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5707e)
                #2  0x00007f7d3a2fa3d3 g_main_loop_run (libglib-2.0.so.0 + 0x573d3)
                #3  0x00007f7d3a55b1c6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x11e1c6)
                #4  0x00007f7d3a3243cd g_thread_proxy (libglib-2.0.so.0 + 0x813cd)
                #5  0x00007f7d39fbfeb2 start_thread (libc.so.6 + 0x89eb2)
                #6  0x00007f7d3a04231c __clone3 (libc.so.6 + 0x10c31c)
                
                Stack trace of thread 23329:
                #0  0x00007f7d3a035f89 __poll (libc.so.6 + 0xfff89)
                #1  0x00007f7d3a2fa07e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5707e)
                #2  0x00007f7d3a2fa3d3 g_main_loop_run (libglib-2.0.so.0 + 0x573d3)
                #3  0x00007f7d35448ef8 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.0.so.18 + 0x15e0ef8)
                #4  0x00007f7d353d8f9f _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1570f9f)
                #5  0x00007f7d3544bad9 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x15e3ad9)
                #6  0x00007f7d39fbfeb2 start_thread (libc.so.6 + 0x89eb2)
                #7  0x00007f7d3a04231c __clone3 (libc.so.6 + 0x10c31c)
                
                Stack trace of thread 23312:
                #0  0x00007f7d3a035f89 __poll (libc.so.6 + 0xfff89)
                #1  0x00007f7d3a2fa07e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5707e)
                #2  0x00007f7d3a2fa19f g_main_context_iteration (libglib-2.0.so.0 + 0x5719f)
                #3  0x00007f7d3a2fa1f1 glib_worker_main (libglib-2.0.so.0 + 0x571f1)
                #4  0x00007f7d3a3243cd g_thread_proxy (libglib-2.0.so.0 + 0x813cd)
                #5  0x00007f7d39fbfeb2 start_thread (libc.so.6 + 0x89eb2)
                #6  0x00007f7d3a04231c __clone3 (libc.so.6 + 0x10c31c)
                
                Stack trace of thread 23324:
                #0  0x00007f7d3a035f89 __poll (libc.so.6 + 0xfff89)
                #1  0x00007f7d3a2fa07e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5707e)
                #2  0x00007f7d3a2fa3d3 g_main_loop_run (libglib-2.0.so.0 + 0x573d3)
                #3  0x00007f7d35448ef8 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.0.so.18 + 0x15e0ef8)
                #4  0x00007f7d353d8f9f _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1570f9f)
                #5  0x00007f7d3544bad9 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x15e3ad9)
                #6  0x00007f7d39fbfeb2 start_thread (libc.so.6 + 0x89eb2)
                #7  0x00007f7d3a04231c __clone3 (libc.so.6 + 0x10c31c)
                
                Stack trace of thread 23319:
                #0  0x00007f7d39fbcc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
                #1  0x00007f7d39fbf668 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x89668)
                #2  0x00007f7d3544c6db _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.0.so.18 + 0x15e46db)
                #3  0x00007f7d353d3033 _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.0.so.18 + 0x156b033)
                #4  0x00007f7d353d71ec _ZN3WTF5sleepENS_7SecondsE (libjavascriptcoregtk-4.0.so.18 + 0x156f1ec)
                #5  0x00007f7d3659d45a _ZZN6WebKit21MemoryPressureMonitor5startEvENKUlvE_clEv.constprop.0 (libwebkit2gtk-4.0.so.37 + 0xd5645a)
                #6  0x00007f7d3659dc39 _ZN3WTF6Detail15CallableWrapperIZN6WebKit21MemoryPressureMonitor5startEvEUlvE_vJEE4callEv (libwebkit2gtk-4.0.so.37 + 0xd56c39)
                #7  0x00007f7d353d8f9f _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1570f9f)
                #8  0x00007f7d3544bad9 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x15e3ad9)
                #9  0x00007f7d39fbfeb2 start_thread (libc.so.6 + 0x89eb2)
                #10 0x00007f7d3a04231c __clone3 (libc.so.6 + 0x10c31c)
                
                Stack trace of thread 23315:
                #0  0x00007f7d3a035f89 __poll (libc.so.6 + 0xfff89)
                #1  0x00007f7d3a2fa07e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5707e)
                #2  0x00007f7d3a2fa3d3 g_main_loop_run (libglib-2.0.so.0 + 0x573d3)
                #3  0x00007f7d35448ef8 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.0.so.18 + 0x15e0ef8)
                #4  0x00007f7d353d8f9f _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1570f9f)
                #5  0x00007f7d3544bad9 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x15e3ad9)
                #6  0x00007f7d39fbfeb2 start_thread (libc.so.6 + 0x89eb2)
                #7  0x00007f7d3a04231c __clone3 (libc.so.6 + 0x10c31c)
                
                Stack trace of thread 23323:
                #0  0x00007f7d3a03acb9 syscall (libc.so.6 + 0x104cb9)
                #1  0x00007f7d3a34df42 g_cond_wait_until (libglib-2.0.so.0 + 0xaaf42)
                #2  0x00007f7d3a2c8761 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x25761)
                #3  0x00007f7d3a324dea g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x81dea)
                #4  0x00007f7d3a3243cd g_thread_proxy (libglib-2.0.so.0 + 0x813cd)
                #5  0x00007f7d39fbfeb2 start_thread (libc.so.6 + 0x89eb2)
                #6  0x00007f7d3a04231c __clone3 (libc.so.6 + 0x10c31c)
                
                Stack trace of thread 23313:
                #0  0x00007f7d3a035f89 __poll (libc.so.6 + 0xfff89)
                #1  0x00007f7d3a2fa07e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5707e)
                #2  0x00007f7d3a2fa19f g_main_context_iteration (libglib-2.0.so.0 + 0x5719f)
                #3  0x00007f7d2f3f556d dconf_gdbus_worker_thread (libdconfsettings.so + 0xb56d)
                #4  0x00007f7d3a3243cd g_thread_proxy (libglib-2.0.so.0 + 0x813cd)
                #5  0x00007f7d39fbfeb2 start_thread (libc.so.6 + 0x89eb2)
                #6  0x00007f7d3a04231c __clone3 (libc.so.6 + 0x10c31c)
                
                Stack trace of thread 23322:
                #0  0x00007f7d3a035f89 __poll (libc.so.6 + 0xfff89)
                #1  0x00007f7d3a2fa07e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5707e)
                #2  0x00007f7d3a2fa3d3 g_main_loop_run (libglib-2.0.so.0 + 0x573d3)
                #3  0x00007f7d35448ef8 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.0.so.18 + 0x15e0ef8)
                #4  0x00007f7d353d8f9f _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1570f9f)
                #5  0x00007f7d3544bad9 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x15e3ad9)
                #6  0x00007f7d39fbfeb2 start_thread (libc.so.6 + 0x89eb2)
                #7  0x00007f7d3a04231c __clone3 (libc.so.6 + 0x10c31c)
                
                Stack trace of thread 23321:
                #0  0x00007f7d3a035f89 __poll (libc.so.6 + 0xfff89)
                #1  0x00007f7d3a2fa07e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5707e)
                #2  0x00007f7d3a2fa3d3 g_main_loop_run (libglib-2.0.so.0 + 0x573d3)
                #3  0x00007f7d35448ef8 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.0.so.18 + 0x15e0ef8)
                #4  0x00007f7d353d8f9f _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1570f9f)
                #5  0x00007f7d3544bad9 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x15e3ad9)
                #6  0x00007f7d39fbfeb2 start_thread (libc.so.6 + 0x89eb2)
                #7  0x00007f7d3a04231c __clone3 (libc.so.6 + 0x10c31c)
                
                Stack trace of thread 23314:
                #0  0x00007f7d39fbcc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
                #1  0x00007f7d39fbf938 pthread_cond_clockwait@GLIBC_2.30 (libc.so.6 + 0x89938)
                #2  0x00007f7d3545afa4 _ZN7bmalloc9Scavenger13threadRunLoopEv (libjavascriptcoregtk-4.0.so.18 + 0x15f2fa4)
                #3  0x00007f7d3545b129 _ZN7bmalloc9Scavenger16threadEntryPointEPS0_ (libjavascriptcoregtk-4.0.so.18 + 0x15f3129)
                #4  0x00007f7d301fbc50 n/a (libstdc++.so.6 + 0xd6c50)
                #5  0x00007f7d39fbfeb2 start_thread (libc.so.6 + 0x89eb2)
                #6  0x00007f7d3a04231c __clone3 (libc.so.6 + 0x10c31c)
                
                Stack trace of thread 23316:
                #0  0x00007f7d3a035f89 __poll (libc.so.6 + 0xfff89)
                #1  0x00007f7d3a2fa07e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5707e)
                #2  0x00007f7d3a2fa3d3 g_main_loop_run (libglib-2.0.so.0 + 0x573d3)
                #3  0x00007f7d35448ef8 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.0.so.18 + 0x15e0ef8)
                #4  0x00007f7d353d8f9f _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1570f9f)
                #5  0x00007f7d3544bad9 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x15e3ad9)
                #6  0x00007f7d39fbfeb2 start_thread (libc.so.6 + 0x89eb2)
                #7  0x00007f7d3a04231c __clone3 (libc.so.6 + 0x10c31c)
                
                Stack trace of thread 23320:
                #0  0x00007f7d3a035f89 __poll (libc.so.6 + 0xfff89)
                #1  0x00007f7d3a2fa07e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5707e)
                #2  0x00007f7d3a2fa3d3 g_main_loop_run (libglib-2.0.so.0 + 0x573d3)
                #3  0x00007f7d35448ef8 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.0.so.18 + 0x15e0ef8)
                #4  0x00007f7d353d8f9f _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.0.so.18 + 0x1570f9f)
                #5  0x00007f7d3544bad9 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.0.so.18 + 0x15e3ad9)
                #6  0x00007f7d39fbfeb2 start_thread (libc.so.6 + 0x89eb2)
                #7  0x00007f7d3a04231c __clone3 (libc.so.6 + 0x10c31c)

GNU gdb (GDB) 11.1
Copyright (C) 2021 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /nix/store/sbp0678f7g6nipxcwm6zwyinih84k8b1-epiphany-42.1/bin/.epiphany-wrapped...
(No debugging symbols found in /nix/store/sbp0678f7g6nipxcwm6zwyinih84k8b1-epiphany-42.1/bin/.epiphany-wrapped)

warning: Can't open file /run/nscd/dbvMdLwv (deleted) during file-backed mapping note processing

warning: core file may not match specified executable file.
[New LWP 23311]
[New LWP 23317]
[New LWP 23329]
[New LWP 23312]
[New LWP 23324]
[New LWP 23319]
[New LWP 23315]
[New LWP 23323]
[New LWP 23313]
[New LWP 23322]
[New LWP 23321]
[New LWP 23314]
[New LWP 23316]
[New LWP 23320]

warning: File "/nix/store/6w8g7njm4mck5dmjxws0z1xnrxvl81xa-glibc-2.34-115/lib/libthread_db.so.1" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/zr3dbwacawag30kqlcgm767ci54172pk-gcc-10.3.0-lib".
To enable execution of this file add
	add-auto-load-safe-path /nix/store/6w8g7njm4mck5dmjxws0z1xnrxvl81xa-glibc-2.34-115/lib/libthread_db.so.1
line to your configuration file "/root/.config/gdb/gdbinit".
To completely disable this security protection add
	set auto-load safe-path /
--Type <RET> for more, q to quit, c to continue without paging--
line to your configuration file "/root/.config/gdb/gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
	info "(gdb)Auto-loading safe path"

warning: Unable to find libthread_db matching inferior's thread library, thread debugging will not be available.
Core was generated by `results/epiphany/bin/epiphany'.
Program terminated with signal SIGTRAP, Trace/breakpoint trap.
#0  0x00007f7d3a300f27 in g_log_structured_array () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libglib-2.0.so.0
[Current thread is 1 (LWP 23311)]
warning: File "/nix/store/khg2yz8aklbagx09h878a6c5vz94b9p0-gcc-10.3.0-lib/lib/libstdc++.so.6.0.28-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/zr3dbwacawag30kqlcgm767ci54172pk-gcc-10.3.0-lib".
(gdb) bt
#0  0x00007f7d3a300f27 in g_log_structured_array () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libglib-2.0.so.0
#1  0x00007f7d3a301335 in g_log_default_handler () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libglib-2.0.so.0
#2  0x00007f7d3ae07728 in trap_handler () from /nix/store/sbp0678f7g6nipxcwm6zwyinih84k8b1-epiphany-42.1/lib/epiphany/libephymisc.so
#3  0x00007f7d3a30157e in g_logv () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libglib-2.0.so.0
#4  0x00007f7d3a30182f in g_log () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libglib-2.0.so.0
#5  0x00007f7d3a533d29 in g_settings_schema_get_value () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgio-2.0.so.0
#6  0x00007f7d3a53437c in g_settings_schema_key_init () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgio-2.0.so.0
#7  0x00007f7d3a5383f5 in g_settings_get_value () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgio-2.0.so.0
#8  0x00007f7d3a538f5b in g_settings_get () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgio-2.0.so.0
#9  0x00007f7d3ae0d17e in load_search_engines_from_settings () from /nix/store/sbp0678f7g6nipxcwm6zwyinih84k8b1-epiphany-42.1/lib/epiphany/libephymisc.so
#10 0x00007f7d3a415f5a in g_type_create_instance () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
#11 0x00007f7d3a3facbd in g_object_new_internal () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
#12 0x00007f7d3a3fc27d in g_object_new_with_properties () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
#13 0x00007f7d3a3fcc31 in g_object_new () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
#14 0x00007f7d3ae0ccf2 in ephy_search_engine_manager_new () from /nix/store/sbp0678f7g6nipxcwm6zwyinih84k8b1-epiphany-42.1/lib/epiphany/libephymisc.so
#15 0x00007f7d3aecad25 in ephy_embed_shell_get_search_engine_manager () from /nix/store/sbp0678f7g6nipxcwm6zwyinih84k8b1-epiphany-42.1/lib/epiphany/libephymain.so
#16 0x00007f7d3ae955b9 in ephy_location_controller_init () from /nix/store/sbp0678f7g6nipxcwm6zwyinih84k8b1-epiphany-42.1/lib/epiphany/libephymain.so
#17 0x00007f7d3a415f5a in g_type_create_instance () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
#18 0x00007f7d3a3facbd in g_object_new_internal () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
#19 0x00007f7d3a3fc6d8 in g_object_new_valist () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
#20 0x00007f7d3a3fcc09 in g_object_new () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
#21 0x00007f7d3aea7a33 in ephy_window_constructed () from /nix/store/sbp0678f7g6nipxcwm6zwyinih84k8b1-epiphany-42.1/lib/epiphany/libephymain.so
#22 0x00007f7d3a3fadaf in g_object_new_internal () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
#23 0x00007f7d3a3fc6d8 in g_object_new_valist () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
#24 0x00007f7d3a3fcc09 in g_object_new () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
#25 0x00007f7d3aea9531 in ephy_window_new () from /nix/store/sbp0678f7g6nipxcwm6zwyinih84k8b1-epiphany-42.1/lib/epiphany/libephymain.so
#26 0x00007f7d3ae998e5 in session_start_element () from /nix/store/sbp0678f7g6nipxcwm6zwyinih84k8b1-epiphany-42.1/lib/epiphany/libephymain.so
#27 0x00007f7d3a2fd6c1 in emit_start_element () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libglib-2.0.so.0
#28 0x00007f7d3a2fea10 in g_markup_parse_context_parse () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libglib-2.0.so.0
#29 0x00007f7d3ae9b5d0 in load_stream_read_cb () from /nix/store/sbp0678f7g6nipxcwm6zwyinih84k8b1-epiphany-42.1/lib/epiphany/libephymain.so
#30 0x00007f7d3a4be33b in async_ready_callback_wrapper () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgio-2.0.so.0
#31 0x00007f7d3a4f1b53 in g_task_return_now () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgio-2.0.so.0
#32 0x00007f7d3a4f1b89 in complete_in_idle_cb () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgio-2.0.so.0
#33 0x00007f7d3a2f9d3f in g_main_context_dispatch () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libglib-2.0.so.0
#34 0x00007f7d3a2fa0e8 in g_main_context_iterate.constprop () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libglib-2.0.so.0
#35 0x00007f7d3a2fa19f in g_main_context_iteration () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libglib-2.0.so.0
--Type <RET> for more, q to quit, c to continue without paging--
#36 0x00007f7d3a51f605 in g_application_run () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgio-2.0.so.0
#37 0x0000000000403bdf in main ()
  ```
There are no release notes for this version: https://gitlab.gnome.org/GNOME/epiphany/-/blob/master/NEWS

cc @jtojnar

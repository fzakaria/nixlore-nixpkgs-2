From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgmodeler: 0.9.3 -> 0.9.4
Date: Sat, 25 Dec 2021 19:33:21 +0000
Message-ID: <152077.c1001065218@nixpkgs.nixlore.dev>
In-Reply-To: <152077@nixpkgs.nixlore.dev>
References: <152077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152077#issuecomment-1001065218
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this PR needs some work.
I may have a go at debugging this soon, but can't do so right now.
```
** pgModeler crashed after receive signal: 11 **

Date/Time: 2021-12-25 20:31:13 
Version: 0.9.4 
Build: 20211225. 
Compilation Qt version: 5.15.3
Running Qt version: 5.15.3

[21] bin/pgmodeler() [0x406cb1]
[20] /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/lib/libc.so.6(+0x3bc10) [0x7f16c7218c10]
[19] /nix/store/86j401pjmqh2ainam81rc2nixkywlf0l-qtbase-5.15.3/lib/libQt5Gui.so.5(_ZNK7QScreen18logicalDotsPerInchEv+0xc) [0x7f16c819e35c]
[18] /nix/store/c4yzwgymxzibsk0i6g1y2126h9ap1j61-pgmodeler-0.9.4/bin/../lib/pgmodeler/libgui.so.1(_ZN10GuiUtilsNs12resizeDialogEP7QWidget+0x89) [0x7f16c94afd09]
[17] /nix/store/c4yzwgymxzibsk0i6g1y2126h9ap1j61-pgmodeler-0.9.4/bin/../lib/pgmodeler/libgui.so.1(_ZN10MainWindow22restoreTemporaryModelsEv+0x16c) [0x7f16c94bc7dc]
[16] /nix/store/86j401pjmqh2ainam81rc2nixkywlf0l-qtbase-5.15.3/lib/libQt5Core.so.5(+0x300440) [0x7f16c7bdc440]
[15] /nix/store/86j401pjmqh2ainam81rc2nixkywlf0l-qtbase-5.15.3/lib/libQt5Core.so.5(+0x30446b) [0x7f16c7be046b]
[14] /nix/store/86j401pjmqh2ainam81rc2nixkywlf0l-qtbase-5.15.3/lib/libQt5Core.so.5(_ZN7QObject5eventEP6QEvent+0x1cf) [0x7f16c7bd20af]
[13] /nix/store/86j401pjmqh2ainam81rc2nixkywlf0l-qtbase-5.15.3/lib/libQt5Widgets.so.5(_ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent+0x7f) [0x7f16c882b76f]
[12] bin/pgmodeler() [0x409378]
[11] /nix/store/86j401pjmqh2ainam81rc2nixkywlf0l-qtbase-5.15.3/lib/libQt5Core.so.5(_ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent+0x12a) [0x7f16c7ba540a]
[10] /nix/store/86j401pjmqh2ainam81rc2nixkywlf0l-qtbase-5.15.3/lib/libQt5Core.so.5(_ZN14QTimerInfoList14activateTimersEv+0x3eb) [0x7f16c7bfc79b]
[9] /nix/store/86j401pjmqh2ainam81rc2nixkywlf0l-qtbase-5.15.3/lib/libQt5Core.so.5(+0x32105c) [0x7f16c7bfd05c]
[8] /nix/store/ldibnigsg44q3wp6v8ikn8kq08lf675c-glib-2.70.1/lib/libglib-2.0.so.0(g_main_context_dispatch+0x25b) [0x7f16c49e9aab]
[7] /nix/store/ldibnigsg44q3wp6v8ikn8kq08lf675c-glib-2.70.1/lib/libglib-2.0.so.0(+0x56d58) [0x7f16c49e9d58]
[6] /nix/store/ldibnigsg44q3wp6v8ikn8kq08lf675c-glib-2.70.1/lib/libglib-2.0.so.0(g_main_context_iteration+0x2f) [0x7f16c49e9e0f]
[5] /nix/store/86j401pjmqh2ainam81rc2nixkywlf0l-qtbase-5.15.3/lib/libQt5Core.so.5(_ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE+0x60) [0x7f16c7bfd3f0]
[4] /nix/store/86j401pjmqh2ainam81rc2nixkywlf0l-qtbase-5.15.3/lib/libQt5Core.so.5(_ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE+0x12b) [0x7f16c7ba3dab]
[3] /nix/store/86j401pjmqh2ainam81rc2nixkywlf0l-qtbase-5.15.3/lib/libQt5Core.so.5(_ZN16QCoreApplication4execEv+0x90) [0x7f16c7bac3a0]
[2] bin/pgmodeler() [0x406a5b]
[1] /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/lib/libc.so.6(__libc_start_main+0xd0) [0x7f16c7204780]
[0] bin/pgmodeler() [0x406b7a]
```

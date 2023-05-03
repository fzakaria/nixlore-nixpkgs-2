From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.lenovo-legion: init at 2023-04-02-16-53-51
Date: Wed, 03 May 2023 08:02:21 +0000
Message-ID: <228506.c1532606131@nixpkgs.nixlore.dev>
In-Reply-To: <228506@nixpkgs.nixlore.dev>
References: <228506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228506#issuecomment-1532606131
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Apr 30 16:46:41 nixos-laptop systemd-coredump[1611]: [🡕] Process 1599 (.xdg-desktop-po) of user 175 dumped core.
                                                     
                                                     Module libxcb-util.so.1 without build-id.
                                                     Module libxkbcommon-x11.so.0 without build-id.
                                                     Module libICE.so.6 without build-id.
                                                     Module libSM.so.6 without build-id.
                                                     Module libxcb-xinput.so.0 without build-id.
...skipping...
                                                       #0  0x00007f994e57cadc __pthread_kill_implementation (libc.so.6 + 0x87adc)
                                                       #1  0x00007f994e52dcb6 raise (libc.so.6 + 0x38cb6)
                                                       #2  0x00007f994e5178ba abort (libc.so.6 + 0x228ba)
                                                       #3  0x00007f994cc99cd7 _ZNK14QMessageLogger5fatalEPKcz (libQt5Core.so.5 + 0x99cd7)
                                                       #4  0x00007f994d326d5b _ZN22QGuiApplicationPrivate25createPlatformIntegrationEv (libQt5Gui.so.5 + 0x126d5b)
                                                       #5  0x00007f994d327270 _ZN22QGuiApplicationPrivate21createEventDispatcherEv (libQt5Gui.so.5 + 0x127270)
                                                       #6  0x00007f994ced2285 _ZN23QCoreApplicationPrivate4initEv (libQt5Core.so.5 + 0x2d2285)
                                                       #7  0x00007f994d32a15c _ZN22QGuiApplicationPrivate4initEv (libQt5Gui.so.5 + 0x12a15c)
                                                       #8  0x00007f9948d76559 _ZN19QApplicationPrivate4initEv (libQt5Widgets.so.5 + 0x176559)
                                                       #9  0x00007f994979f869 _ZN15sipQApplicationC2ERiPPci (QtWidgets.abi3.so + 0x39f869)
                                                       #10 0x00007f994979f947 init_type_QApplication (QtWidgets.abi3.so + 0x39f947)
                                                       #11 0x00007f994ca4b58a sipSimpleWrapper_init (sip.cpython-310-x86_64-linux-gnu.so + 0x1d58a)
                                                       #12 0x00007f994e8da287 type_call (libpython3.10.so.1.0 + 0xda287)
                                                       #13 0x00007f994e91f930 _PyObject_MakeTpCall (libpython3.10.so.1.0 + 0x11f930)
                                                       #14 0x00007f994e85ec29 call_function (libpython3.10.so.1.0 + 0x5ec29)
                                                       #15 0x00007f994e863221 _PyEval_EvalFrameDefault (libpython3.10.so.1.0 + 0x63221)
                                                       #16 0x00007f994e9a7206 _PyEval_Vector (libpython3.10.so.1.0 + 0x1a7206)
                                                       #17 0x00007f994e85ec78 call_function (libpython3.10.so.1.0 + 0x5ec78)
                                                       #18 0x00007f994e863221 _PyEval_EvalFrameDefault (libpython3.10.so.1.0 + 0x63221)
                                                       #19 0x00007f994e9a7206 _PyEval_Vector (libpython3.10.so.1.0 + 0x1a7206)
                                                       #20 0x00007f994e9aef8f PyEval_EvalCode (libpython3.10.so.1.0 + 0x1aef8f)
                                                       #21 0x00007f994eaa6040 run_mod (libpython3.10.so.1.0 + 0x2a6040)
                                                       #22 0x00007f994eaae906 _PyRun_SimpleFileObject (libpython3.10.so.1.0 + 0x2ae906)
                                                       #23 0x00007f994eaaf121 _PyRun_AnyFileObject (libpython3.10.so.1.0 + 0x2af121)
                                                       #24 0x00007f994eab426a Py_RunMain (libpython3.10.so.1.0 + 0x2b426a)
                                                       #25 0x00007f994e518ace __libc_start_call_main (libc.so.6 + 0x23ace)
                                                       #26 0x00007f994e518b89 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x23b89)
                                                       #27 0x0000000000401075 _start (python3.10 + 0x1075)
                                                       
                                                       Stack trace of thread 280330:
                                                       #0  0x00007f994e5ef77f __poll (libc.so.6 + 0xfa77f)
                                                       #1  0x00007f994c316fde g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5dfde)
                                                       #2  0x00007f994c3170fc g_main_context_iteration (libglib-2.0.so.0 + 0x5e0fc)
                                                       #3  0x00007f994cf240e6 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3240e6)
                                                       #4  0x00007f994ceca143 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2ca143)
                                                       #5  0x00007f994ccd4277 _ZN7QThread4execEv (libQt5Core.so.5 + 0xd4277)
                                                       #6  0x00007f9949f754b7 _ZN22QDBusConnectionManager3runEv (libQt5DBus.so.5 + 0x194b7)
                                                       #7  0x00007f994ccd564c _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xd564c)
                                                       #8  0x00007f994e57ae24 start_thread (libc.so.6 + 0x85e24)
                                                       #9  0x00007f994e5fc9b0 __clone3 (libc.so.6 + 0x1079b0)
                                                       ELF object binary architecture: AMD x86-64
░░ Subject: Process 280294 (.legion_gui-wra) dumped core
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ Documentation: man:core(5)
░░ 
░░ Process 280294 (.legion_gui-wra) crashed and dumped core.
░░ 
░░ This usually indicates a programming error in the crashing program and
░░ should be reported to its vendor as a bug.
```

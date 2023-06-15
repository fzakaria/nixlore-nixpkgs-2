From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Thu, 15 Jun 2023 20:40:03 +0000
Message-ID: <237978.c1593696960@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1593696960
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Jun 15 22:32:34 bsPF1201 systemd-coredump[5957]: [🡕] Process 3876 (code) of user 1000 dumped core.

                                                 Module librsvg-2.so.2 without build-id.
                                                 Module libpixbufloader-svg.so without build-id.
                                                 Module libtasn1.so.6 without build-id.
                                                 Module libnssckbi.so without build-id.
                                                 Module libfreeblpriv3.so without build-id.
                                                 Module libsoftokn3.so without build-id.
                                                 Module libgpg-error.so.0 without build-id.
                                                 Module libgcrypt.so.20 without build-id.
                                                 Module libsecret-1.so.0 without build-id.
                                                 Module keytar.node without build-id.
                                                 Module libxkbfile.so.1 without build-id.
                                                 Module keymapping.node without build-id.
                                                 Module vscode-sqlite3.node without build-id.
                                                 Module spdlog.node without build-id.
                                                 Module vscode-policy-watcher.node without build-id.
                                                 Module libudev.so.1 without build-id.
                                                 Module libdconfsettings.so without build-id.
                                                 Module libbrotlicommon.so.1 without build-id.
                                                 Module libGLX.so.0 without build-id.
                                                 Module libGLdispatch.so.0 without build-id.
                                                 Module libdatrie.so.1 without build-id.
                                                 Module libxml2.so.2 without build-id.
                                                 Module libjson-glib-1.0.so.0 without build-id.
                                                 Module libjpeg.so.62 without build-id.
                                                 Module libbrotlidec.so.1 without build-id.
                                                 Module libbz2.so.1 without build-id.
                                                 Module libgraphite2.so.3 without build-id.
                                                 Module libXinerama.so.1 without build-id.
                                                 Module libXcursor.so.1 without build-id.
                                                 Module libcap.so.2 without build-id.
                                                 Module libpcre.so.1 without build-id.
                                                 Module libXdmcp.so.6 without build-id.
                                                 Module libXau.so.6 without build-id.
                                                 Module libxcb-randr.so.0 without build-id.
                                                 Module libGL.so.1 without build-id.
                                                 Module libXrender.so.1 without build-id.
                                                 Module libxcb-render.so.0 without build-id.
                                                 Module libxcb-shm.so.0 without build-id.
                                                 Module libpng16.so.16 without build-id.
                                                 Module libEGL.so.1 without build-id.
                                                 Module libfreetype.so.6 without build-id.
                                                 Module libthai.so.0 without build-id.
                                                 Module libtracker-sparql-3.0.so.0 without build-id.
                                                 Module libXi.so.6 without build-id.
                                                 Module libepoxy.so.0 without build-id.
                                                 Module libfribidi.so.0 without build-id.
                                                 Module libfontconfig.so.1 without build-id.
                                                 Module libpangoft2-1.0.so.0 without build-id.
                                                 Module libharfbuzz.so.0 without build-id.
                                                 Module libpangocairo-1.0.so.0 without build-id.
                                                 Module libsystemd.so.0 without build-id.
                                                 Module libplc4.so without build-id.
                                                 Module libplds4.so without build-id.
                                                 Module libselinux.so.1 without build-id.
                                                 Module libz.so.1 without build-id.
                                                 Module libpcre2-8.so.0 without build-id.
                                                 Module libffi.so.8 without build-id.
                                                 Module libgcc_s.so.1 without build-id.
                                                 Module libatspi.so.0 without build-id.
                                                 Module libasound.so.2 without build-id.
                                                 Module libxkbcommon.so.0 without build-id.
                                                 Module libxcb.so.1 without build-id.
                                                 Module libexpat.so.1 without build-id.
                                                 Module libXrandr.so.2 without build-id.
                                                 Module libXfixes.so.3 without build-id.
                                                 Module libXext.so.6 without build-id.
                                                 Module libXdamage.so.1 without build-id.
                                                 Module libXcomposite.so.1 without build-id.
                                                 Module libX11.so.6 without build-id.
                                                 Module libpango-1.0.so.0 without build-id.
                                                 Module libdrm.so.2 without build-id.
                                                 Module libdbus-1.so.3 without build-id.
                                                 Module libatk-bridge-2.0.so.0 without build-id.
                                                 Module libatk-1.0.so.0 without build-id.
                                                 Module libnspr4.so without build-id.
                                                 Module libsmime3.so without build-id.
                                                 Module libnssutil3.so without build-id.
                                                 Module libnss3.so without build-id.
                                                 Stack trace of thread 3876:
                                                 #0  0x000056122258faca n/a (code + 0x893faca)
                                                 #1  0x000056122258fbcc n/a (code + 0x893fbcc)
                                                 #2  0x000056122258fbcc n/a (code + 0x893fbcc)
                                                 #3  0x000056122258fbcc n/a (code + 0x893fbcc)
                                                 #4  0x000056122258fbcc n/a (code + 0x893fbcc)
                                                 #5  0x000056122258ed20 n/a (code + 0x893ed20)
                                                 #6  0x000056122258fde2 n/a (code + 0x893fde2)
                                                 #7  0x00005612225a7e9e n/a (code + 0x8957e9e)
                                                 #8  0x00005612225d3fb7 n/a (code + 0x8983fb7)
                                                 #9  0x00005612200ab1ad n/a (code + 0x645b1ad)
                                                 #10 0x00005612200acfb7 n/a (code + 0x645cfb7)
                                                 #11 0x000056121bd69c9e n/a (code + 0x2119c9e)
                                                 #12 0x000056121c68fc69 n/a (code + 0x2a3fc69)
                                                 #13 0x000056121c6915fe n/a (code + 0x2a415fe)
                                                 #14 0x000056121c68d50e n/a (code + 0x2a3d50e)
                                                 #15 0x000056121c69eaa5 n/a (code + 0x2a4eaa5)
                                                 #16 0x000056121bb8e285 n/a (code + 0x1f3e285)
                                                 #17 0x000056121bb8d7d9 n/a (code + 0x1f3d7d9)
                                                 #18 0x000056121faa1ce7 n/a (code + 0x5e51ce7)
                                                 #19 0x000056121faa01ea n/a (code + 0x5e501ea)
                                                 #20 0x000056121fa9fc5d wl_display_dispatch_queue_pending (code + 0x5e4fc5d)
                                                 #21 0x000056121c677876 n/a (code + 0x2a27876)
                                                 #22 0x000056121c6ab53d n/a (code + 0x2a5b53d)
                                                 #23 0x00007f6fabf16d7d g_main_context_dispatch (libglib-2.0.so.0 + 0x5dd7d)
                                                 #24 0x00007f6fabf17028 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5e028)
                                                 #25 0x00007f6fabf170bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e0bc)
                                                 #26 0x000056121eaad325 n/a (code + 0x4e5d325)
                                                 #27 0x000056121eb0b96c n/a (code + 0x4ebb96c)
                                                 #28 0x000056121eacef18 n/a (code + 0x4e7ef18)
                                                 #29 0x000056121dc683ef n/a (code + 0x40183ef)
                                                 #30 0x000056121dc6a312 n/a (code + 0x401a312)
                                                 #31 0x000056121dc65b2d n/a (code + 0x4015b2d)
                                                 #32 0x000056121be8b904 n/a (code + 0x223b904)
                                                 #33 0x000056121be8cd21 n/a (code + 0x223cd21)
                                                 #34 0x000056121be8cad2 n/a (code + 0x223cad2)
                                                 #35 0x000056121be89cd2 n/a (code + 0x2239cd2)
                                                 #36 0x000056121be8a405 n/a (code + 0x223a405)
                                                 #37 0x000056121bbe523d n/a (code + 0x1f9523d)
                                                 #38 0x00007f6faaa8face __libc_start_call_main (libc.so.6 + 0x23ace)
                                                 #39 0x00007f6faaa8fb89 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x23b89)
                                                 #40 0x000056121b87a02a _start (code + 0x1c2a02a)

                                                 Stack trace of thread 3883:
                                                 #0  0x00007f6faab3daf7 wait4 (libc.so.6 + 0xd1af7)
                                                 #1  0x000056121eb47785 n/a (code + 0x4ef7785)
                                                 #2  0x000056121eb44a10 n/a (code + 0x4ef4a10)
                                                 #3  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #4  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3884:
                                                 #0  0x00007f6faab73dc6 epoll_wait (libc.so.6 + 0x107dc6)
                                                 #1  0x000056121ec8c8d4 n/a (code + 0x503c8d4)
                                                 #2  0x000056121ec8a5ff n/a (code + 0x503a5ff)
                                                 #3  0x000056121eb5cb7a n/a (code + 0x4f0cb7a)
                                                 #4  0x000056121eb0b96c n/a (code + 0x4ebb96c)
                                                 #5  0x000056121eacef18 n/a (code + 0x4e7ef18)
                                                 #6  0x000056121eb2a748 n/a (code + 0x4eda748)
                                                 #7  0x000056121eb153bd n/a (code + 0x4ec53bd)
                                                 #8  0x000056121eb2a8e1 n/a (code + 0x4eda8e1)
                                                 #9  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #10 0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #11 0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3889:
                                                 #0  0x00007f6faab73dc6 epoll_wait (libc.so.6 + 0x107dc6)
                                                 #1  0x000056121bbe288b n/a (code + 0x1f9288b)
                                                 #2  0x000056121bbd4320 uv_run (code + 0x1f84320)
                                                 #3  0x0000561222746472 n/a (code + 0x8af6472)
                                                 #4  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3893:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf9a70 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0x8da70)
                                                 #2  0x000056121bbdfb00 uv_sem_wait (code + 0x1f8fb00)
                                                 #3  0x00005612227bacdd n/a (code + 0x8b6acdd)
                                                 #4  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3892:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf11d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x000056121bbdfcc9 uv_cond_wait (code + 0x1f8fcc9)
                                                 #3  0x000056122274422e n/a (code + 0x8af422e)
                                                 #4  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3894:
                                                 #0  0x00007f6faab6bd8d syscall (libc.so.6 + 0xffd8d)
                                                 #1  0x00007f6fabf708bf g_cond_wait (libglib-2.0.so.0 + 0xb78bf)
                                                 #2  0x00007f6fabee101b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2801b)
                                                 #3  0x00007f6fabf43c92 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x8ac92)
                                                 #4  0x00007f6fabf4364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                                                 #5  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #6  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3895:
                                                 #0  0x00007f6faab6677f __poll (libc.so.6 + 0xfa77f)
                                                 #1  0x00007f6fabf16f9e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5df9e)
                                                 #2  0x00007f6fabf170bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e0bc)
                                                 #3  0x00007f6fabf17101 glib_worker_main (libglib-2.0.so.0 + 0x5e101)
                                                 #4  0x00007f6fabf4364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                                                 #5  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #6  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3897:
                                                 #0  0x00007f6faab6677f __poll (libc.so.6 + 0xfa77f)
                                                 #1  0x00007f6fabf16f9e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5df9e)
                                                 #2  0x00007f6fabf170bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e0bc)
                                                 #3  0x00007f6f5493788d dconf_gdbus_worker_thread (libdconfsettings.so + 0xb88d)
                                                 #4  0x00007f6fabf4364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                                                 #5  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #6  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3910:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf11d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x000056121eb48fa1 n/a (code + 0x4ef8fa1)
                                                 #3  0x000056121eb4973a n/a (code + 0x4ef973a)
                                                 #4  0x000056121eaace4b n/a (code + 0x4e5ce4b)
                                                 #5  0x000056121eb0b96c n/a (code + 0x4ebb96c)
                                                 #6  0x000056121eacef18 n/a (code + 0x4e7ef18)
                                                 #7  0x000056121eb2a748 n/a (code + 0x4eda748)
                                                 #8  0x000056121eb2a8e1 n/a (code + 0x4eda8e1)
                                                 #9  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #10 0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #11 0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3898:
                                                 #0  0x00007f6faab6677f __poll (libc.so.6 + 0xfa77f)
                                                 #1  0x00007f6fabf16f9e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5df9e)
                                                 #2  0x00007f6fabf172df g_main_loop_run (libglib-2.0.so.0 + 0x5e2df)
                                                 #3  0x00007f6fabdf0986 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x122986)
                                                 #4  0x00007f6fabf4364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                                                 #5  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #6  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3916:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf11d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x000056121bbdfcc9 uv_cond_wait (code + 0x1f8fcc9)
                                                 #3  0x000056121bbd0a78 n/a (code + 0x1f80a78)
                                                 #4  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3952:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf14bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                                                 #2  0x000056121eb490e2 n/a (code + 0x4ef90e2)
                                                 #3  0x000056121eb49b28 n/a (code + 0x4ef9b28)
                                                 #4  0x000056121eb235d8 n/a (code + 0x4ed35d8)
                                                 #5  0x000056121eb240f2 n/a (code + 0x4ed40f2)
                                                 #6  0x000056121eb23d8d n/a (code + 0x4ed3d8d)
                                                 #7  0x000056121eb23c85 n/a (code + 0x4ed3c85)
                                                 #8  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3902:
                                                 #0  0x00007f6faab6274c read (libc.so.6 + 0xf674c)
                                                 #1  0x000056121bd63b7e n/a (code + 0x2113b7e)
                                                 #2  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #3  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #4  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 5955:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf14bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                                                 #2  0x000056121eb490e2 n/a (code + 0x4ef90e2)
                                                 #3  0x000056121eb49b28 n/a (code + 0x4ef9b28)
                                                 #4  0x000056121eb235d8 n/a (code + 0x4ed35d8)
                                                 #5  0x000056121eb23ee7 n/a (code + 0x4ed3ee7)
                                                 #6  0x000056121eb23d5d n/a (code + 0x4ed3d5d)
                                                 #7  0x000056121eb23c71 n/a (code + 0x4ed3c71)
                                                 #8  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 5954:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf14bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                                                 #2  0x000056121eb490e2 n/a (code + 0x4ef90e2)
                                                 #3  0x000056121eb49b28 n/a (code + 0x4ef9b28)
                                                 #4  0x000056121eb235d8 n/a (code + 0x4ed35d8)
                                                 #5  0x000056121eb240f2 n/a (code + 0x4ed40f2)
                                                 #6  0x000056121eb23d5d n/a (code + 0x4ed3d5d)
                                                 #7  0x000056121eb23c71 n/a (code + 0x4ed3c71)
                                                 #8  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3907:
                                                 #0  0x00007f6faab6677f __poll (libc.so.6 + 0xfa77f)
                                                 #1  0x000056121eb50a81 n/a (code + 0x4f00a81)
                                                 #2  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #3  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #4  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3908:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf14bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                                                 #2  0x000056121eb490e2 n/a (code + 0x4ef90e2)
                                                 #3  0x000056121eb49b28 n/a (code + 0x4ef9b28)
                                                 #4  0x000056121eb235d8 n/a (code + 0x4ed35d8)
                                                 #5  0x000056121eb240f2 n/a (code + 0x4ed40f2)
                                                 #6  0x000056121eb23dbd n/a (code + 0x4ed3dbd)
                                                 #7  0x000056121eb23c7b n/a (code + 0x4ed3c7b)
                                                 #8  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3911:
                                                 #0  0x00007f6faab73dc6 epoll_wait (libc.so.6 + 0x107dc6)
                                                 #1  0x000056121bd71b7d n/a (code + 0x2121b7d)
                                                 #2  0x000056121bd3d8f7 n/a (code + 0x20ed8f7)
                                                 #3  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #4  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3915:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf11d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x000056121bbdfcc9 uv_cond_wait (code + 0x1f8fcc9)
                                                 #3  0x000056121bbd0a78 n/a (code + 0x1f80a78)
                                                 #4  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 5952:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf14bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                                                 #2  0x000056121eb490e2 n/a (code + 0x4ef90e2)
                                                 #3  0x000056121eb49b28 n/a (code + 0x4ef9b28)
                                                 #4  0x000056121eb235d8 n/a (code + 0x4ed35d8)
                                                 #5  0x000056121eb240f2 n/a (code + 0x4ed40f2)
                                                 #6  0x000056121eb23d5d n/a (code + 0x4ed3d5d)
                                                 #7  0x000056121eb23c71 n/a (code + 0x4ed3c71)
                                                 #8  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3984:
                                                 #0  0x00007f6faab68f2c __select (libc.so.6 + 0xfcf2c)
                                                 #1  0x00007f6f49ec14d7 _ZN15vscode_keyboard15ListenToXEventsEPv (keymapping.node + 0xd4d7)
                                                 #2  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #3  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 5953:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf14bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                                                 #2  0x000056121eb490e2 n/a (code + 0x4ef90e2)
                                                 #3  0x000056121eb49b28 n/a (code + 0x4ef9b28)
                                                 #4  0x000056121eb235d8 n/a (code + 0x4ed35d8)
                                                 #5  0x000056121eb240f2 n/a (code + 0x4ed40f2)
                                                 #6  0x000056121eb23d5d n/a (code + 0x4ed3d5d)
                                                 #7  0x000056121eb23c71 n/a (code + 0x4ed3c71)
                                                 #8  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3888:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf11d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x000056121eb48fa1 n/a (code + 0x4ef8fa1)
                                                 #3  0x000056121eb4973a n/a (code + 0x4ef973a)
                                                 #4  0x000056121eaace4b n/a (code + 0x4e5ce4b)
                                                 #5  0x000056121eb0b96c n/a (code + 0x4ebb96c)
                                                 #6  0x000056121eacef18 n/a (code + 0x4e7ef18)
                                                 #7  0x000056121eb2a748 n/a (code + 0x4eda748)
                                                 #8  0x000056121eb2a8e1 n/a (code + 0x4eda8e1)
                                                 #9  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #10 0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #11 0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 5921:
                                                 #0  0x00007f6faab6bd8d syscall (libc.so.6 + 0xffd8d)
                                                 #1  0x00007f6fabf709fc g_cond_wait_until (libglib-2.0.so.0 + 0xb79fc)
                                                 #2  0x00007f6fabee0ff1 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x27ff1)
                                                 #3  0x00007f6fabee15e1 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x285e1)
                                                 #4  0x00007f6fabf43e4d g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x8ae4d)
                                                 #5  0x00007f6fabf4364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                                                 #6  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #7  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 5943:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf14bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                                                 #2  0x000056121eb490e2 n/a (code + 0x4ef90e2)
                                                 #3  0x000056121eb49b28 n/a (code + 0x4ef9b28)
                                                 #4  0x000056121eb235d8 n/a (code + 0x4ed35d8)
                                                 #5  0x000056121eb240f2 n/a (code + 0x4ed40f2)
                                                 #6  0x000056121eb23d5d n/a (code + 0x4ed3d5d)
                                                 #7  0x000056121eb23c71 n/a (code + 0x4ed3c71)
                                                 #8  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3906:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf14bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                                                 #2  0x000056121eb490e2 n/a (code + 0x4ef90e2)
                                                 #3  0x000056121eb49b28 n/a (code + 0x4ef9b28)
                                                 #4  0x000056121eb235d8 n/a (code + 0x4ed35d8)
                                                 #5  0x000056121eb240f2 n/a (code + 0x4ed40f2)
                                                 #6  0x000056121eb23d5d n/a (code + 0x4ed3d5d)
                                                 #7  0x000056121eb23c71 n/a (code + 0x4ed3c71)
                                                 #8  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3909:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf11d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x000056121eb48fa1 n/a (code + 0x4ef8fa1)
                                                 #3  0x000056121fc752aa n/a (code + 0x60252aa)
                                                 #4  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #5  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #6  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3877:
                                                 #0  0x00007f6faab6677f __poll (libc.so.6 + 0xfa77f)
                                                 #1  0x000056121e25c3d4 n/a (code + 0x460c3d4)
                                                 #2  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #3  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #4  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3899:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf11d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x000056121eb48fa1 n/a (code + 0x4ef8fa1)
                                                 #3  0x000056121eb49b17 n/a (code + 0x4ef9b17)
                                                 #4  0x000056121eb23636 n/a (code + 0x4ed3636)
                                                 #5  0x000056121eb240f2 n/a (code + 0x4ed40f2)
                                                 #6  0x000056121eb23d8d n/a (code + 0x4ed3d8d)
                                                 #7  0x000056121eb23c85 n/a (code + 0x4ed3c85)
                                                 #8  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3887:
                                                 #0  0x00007f6faab73dc6 epoll_wait (libc.so.6 + 0x107dc6)
                                                 #1  0x000056121ec8c8d4 n/a (code + 0x503c8d4)
                                                 #2  0x000056121ec8a5ff n/a (code + 0x503a5ff)
                                                 #3  0x000056121eb5cacb n/a (code + 0x4f0cacb)
                                                 #4  0x000056121eb0b96c n/a (code + 0x4ebb96c)
                                                 #5  0x000056121eacef18 n/a (code + 0x4e7ef18)
                                                 #6  0x000056121eb2a748 n/a (code + 0x4eda748)
                                                 #7  0x000056121dc6b0bf n/a (code + 0x401b0bf)
                                                 #8  0x000056121eb2a8e1 n/a (code + 0x4eda8e1)
                                                 #9  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #10 0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #11 0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3891:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf11d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x000056121bbdfcc9 uv_cond_wait (code + 0x1f8fcc9)
                                                 #3  0x000056122274422e n/a (code + 0x8af422e)
                                                 #4  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3914:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf11d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x000056121bbdfcc9 uv_cond_wait (code + 0x1f8fcc9)
                                                 #3  0x000056121bbd0a78 n/a (code + 0x1f80a78)
                                                 #4  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3890:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf11d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x000056121bbdfcc9 uv_cond_wait (code + 0x1f8fcc9)
                                                 #3  0x000056122274422e n/a (code + 0x8af422e)
                                                 #4  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3901:
                                                 #0  0x00007f6faab73dc6 epoll_wait (libc.so.6 + 0x107dc6)
                                                 #1  0x000056121ec8c8d4 n/a (code + 0x503c8d4)
                                                 #2  0x000056121ec8a5ff n/a (code + 0x503a5ff)
                                                 #3  0x000056121eb5cacb n/a (code + 0x4f0cacb)
                                                 #4  0x000056121eb0b96c n/a (code + 0x4ebb96c)
                                                 #5  0x000056121eacef18 n/a (code + 0x4e7ef18)
                                                 #6  0x000056121eb2a748 n/a (code + 0x4eda748)
                                                 #7  0x000056121eb2a8e1 n/a (code + 0x4eda8e1)
                                                 #8  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3913:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf11d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x000056121bbdfcc9 uv_cond_wait (code + 0x1f8fcc9)
                                                 #3  0x000056121bbd0a78 n/a (code + 0x1f80a78)
                                                 #4  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 3975:
                                                 #0  0x00007f6faab73dc6 epoll_wait (libc.so.6 + 0x107dc6)
                                                 #1  0x000056121ec8c8d4 n/a (code + 0x503c8d4)
                                                 #2  0x000056121ec8a5ff n/a (code + 0x503a5ff)
                                                 #3  0x000056121eb5cb7a n/a (code + 0x4f0cb7a)
                                                 #4  0x000056121eb0b96c n/a (code + 0x4ebb96c)
                                                 #5  0x000056121eacef18 n/a (code + 0x4e7ef18)
                                                 #6  0x000056121eb2a748 n/a (code + 0x4eda748)
                                                 #7  0x000056121eb2a8e1 n/a (code + 0x4eda8e1)
                                                 #8  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 5906:
                                                 #0  0x00007f6faaaee9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007f6faaaf14bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                                                 #2  0x000056121eb490e2 n/a (code + 0x4ef90e2)
                                                 #3  0x000056121eb49b28 n/a (code + 0x4ef9b28)
                                                 #4  0x000056121eb235d8 n/a (code + 0x4ed35d8)
                                                 #5  0x000056121eb240f2 n/a (code + 0x4ed40f2)
                                                 #6  0x000056121eb23d5d n/a (code + 0x4ed3d5d)
                                                 #7  0x000056121eb23c71 n/a (code + 0x4ed3c71)
                                                 #8  0x000056121eb4d5b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007f6faaaf1dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007f6faab739b0 __clone3 (libc.so.6 + 0x1079b0)
                                                 ELF object binary architecture: AMD x86-64
```

```
Jun 15 22:33:02 bsPF1201 systemd-coredump[6209]: [🡕] Process 6041 (code) of user 1000 dumped core.

                                                 Module libxkbfile.so.1 without build-id.
                                                 Module keymapping.node without build-id.
                                                 Module vscode-sqlite3.node without build-id.
                                                 Module spdlog.node without build-id.
                                                 Module vscode-policy-watcher.node without build-id.
                                                 Module libudev.so.1 without build-id.
                                                 Module libdconfsettings.so without build-id.
                                                 Module libbrotlicommon.so.1 without build-id.
                                                 Module libGLX.so.0 without build-id.
                                                 Module libGLdispatch.so.0 without build-id.
                                                 Module libdatrie.so.1 without build-id.
                                                 Module libxml2.so.2 without build-id.
                                                 Module libjson-glib-1.0.so.0 without build-id.
                                                 Module libjpeg.so.62 without build-id.
                                                 Module libbrotlidec.so.1 without build-id.
                                                 Module libbz2.so.1 without build-id.
                                                 Module libgraphite2.so.3 without build-id.
                                                 Module libXinerama.so.1 without build-id.
                                                 Module libXcursor.so.1 without build-id.
                                                 Module libcap.so.2 without build-id.
                                                 Module libpcre.so.1 without build-id.
                                                 Module libXdmcp.so.6 without build-id.
                                                 Module libXau.so.6 without build-id.
                                                 Module libxcb-randr.so.0 without build-id.
                                                 Module libGL.so.1 without build-id.
                                                 Module libXrender.so.1 without build-id.
                                                 Module libxcb-render.so.0 without build-id.
                                                 Module libxcb-shm.so.0 without build-id.
                                                 Module libpng16.so.16 without build-id.
                                                 Module libEGL.so.1 without build-id.
                                                 Module libfreetype.so.6 without build-id.
                                                 Module libthai.so.0 without build-id.
                                                 Module libtracker-sparql-3.0.so.0 without build-id.
                                                 Module libXi.so.6 without build-id.
                                                 Module libepoxy.so.0 without build-id.
                                                 Module libfribidi.so.0 without build-id.
                                                 Module libfontconfig.so.1 without build-id.
                                                 Module libpangoft2-1.0.so.0 without build-id.
                                                 Module libharfbuzz.so.0 without build-id.
                                                 Module libpangocairo-1.0.so.0 without build-id.
                                                 Module libsystemd.so.0 without build-id.
                                                 Module libplc4.so without build-id.
                                                 Module libplds4.so without build-id.
                                                 Module libselinux.so.1 without build-id.
                                                 Module libz.so.1 without build-id.
                                                 Module libpcre2-8.so.0 without build-id.
                                                 Module libffi.so.8 without build-id.
                                                 Module libgcc_s.so.1 without build-id.
                                                 Module libatspi.so.0 without build-id.
                                                 Module libasound.so.2 without build-id.
                                                 Module libxkbcommon.so.0 without build-id.
                                                 Module libxcb.so.1 without build-id.
                                                 Module libexpat.so.1 without build-id.
                                                 Module libXrandr.so.2 without build-id.
                                                 Module libXfixes.so.3 without build-id.
                                                 Module libXext.so.6 without build-id.
                                                 Module libXdamage.so.1 without build-id.
                                                 Module libXcomposite.so.1 without build-id.
                                                 Module libX11.so.6 without build-id.
                                                 Module libpango-1.0.so.0 without build-id.
                                                 Module libdrm.so.2 without build-id.
                                                 Module libdbus-1.so.3 without build-id.
                                                 Module libatk-bridge-2.0.so.0 without build-id.
                                                 Module libatk-1.0.so.0 without build-id.
                                                 Module libnspr4.so without build-id.
                                                 Module libsmime3.so without build-id.
                                                 Module libnssutil3.so without build-id.
                                                 Module libnss3.so without build-id.
                                                 Stack trace of thread 6041:
                                                 #0  0x000055773c1c3ac6 n/a (code + 0x893fac6)
                                                 #1  0x000055773c1c3bcc n/a (code + 0x893fbcc)
                                                 #2  0x000055773c1c3bcc n/a (code + 0x893fbcc)
                                                 #3  0x000055773c1c3bcc n/a (code + 0x893fbcc)
                                                 #4  0x000055773c1c3bcc n/a (code + 0x893fbcc)
                                                 #5  0x000055773c1c3bcc n/a (code + 0x893fbcc)
                                                 #6  0x000055773c1c3bcc n/a (code + 0x893fbcc)
                                                 #7  0x000055773c1c3bcc n/a (code + 0x893fbcc)
                                                 #8  0x000055773c1c2d20 n/a (code + 0x893ed20)
                                                 #9  0x000055773c1c3de2 n/a (code + 0x893fde2)
                                                 #10 0x000055773c1dbe9e n/a (code + 0x8957e9e)
                                                 #11 0x000055773c207fb7 n/a (code + 0x8983fb7)
                                                 #12 0x0000557739cdf1ad n/a (code + 0x645b1ad)
                                                 #13 0x0000557739ce0fb7 n/a (code + 0x645cfb7)
                                                 #14 0x000055773599dc9e n/a (code + 0x2119c9e)
                                                 #15 0x00005577362c3c69 n/a (code + 0x2a3fc69)
                                                 #16 0x00005577362c55fe n/a (code + 0x2a415fe)
                                                 #17 0x00005577362c150e n/a (code + 0x2a3d50e)
                                                 #18 0x00005577362d2aa5 n/a (code + 0x2a4eaa5)
                                                 #19 0x00005577357c2285 n/a (code + 0x1f3e285)
                                                 #20 0x00005577357c17d9 n/a (code + 0x1f3d7d9)
                                                 #21 0x00005577396d5ce7 n/a (code + 0x5e51ce7)
                                                 #22 0x00005577396d41ea n/a (code + 0x5e501ea)
                                                 #23 0x00005577396d3c5d wl_display_dispatch_queue_pending (code + 0x5e4fc5d)
                                                 #24 0x00005577362ab876 n/a (code + 0x2a27876)
                                                 #25 0x00005577362df53d n/a (code + 0x2a5b53d)
                                                 #26 0x00007fcf6bd16d7d g_main_context_dispatch (libglib-2.0.so.0 + 0x5dd7d)
                                                 #27 0x00007fcf6bd17028 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5e028)
                                                 #28 0x00007fcf6bd170bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e0bc)
                                                 #29 0x00005577386e1325 n/a (code + 0x4e5d325)
                                                 #30 0x000055773873f96c n/a (code + 0x4ebb96c)
                                                 #31 0x0000557738702f18 n/a (code + 0x4e7ef18)
                                                 #32 0x000055773789c3ef n/a (code + 0x40183ef)
                                                 #33 0x000055773789e312 n/a (code + 0x401a312)
                                                 #34 0x0000557737899b2d n/a (code + 0x4015b2d)
                                                 #35 0x0000557735abf904 n/a (code + 0x223b904)
                                                 #36 0x0000557735ac0d21 n/a (code + 0x223cd21)
                                                 #37 0x0000557735ac0ad2 n/a (code + 0x223cad2)
                                                 #38 0x0000557735abdcd2 n/a (code + 0x2239cd2)
                                                 #39 0x0000557735abe405 n/a (code + 0x223a405)
                                                 #40 0x000055773581923d n/a (code + 0x1f9523d)
                                                 #41 0x00007fcf6a92face __libc_start_call_main (libc.so.6 + 0x23ace)
                                                 #42 0x00007fcf6a92fb89 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x23b89)
                                                 #43 0x00005577354ae02a _start (code + 0x1c2a02a)

                                                 Stack trace of thread 6048:
                                                 #0  0x00007fcf6a9ddaf7 wait4 (libc.so.6 + 0xd1af7)
                                                 #1  0x000055773877b785 n/a (code + 0x4ef7785)
                                                 #2  0x0000557738778a10 n/a (code + 0x4ef4a10)
                                                 #3  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #4  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6042:
                                                 #0  0x00007fcf6aa0677f __poll (libc.so.6 + 0xfa77f)
                                                 #1  0x0000557737e903d4 n/a (code + 0x460c3d4)
                                                 #2  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #3  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #4  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6050:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9914bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                                                 #2  0x000055773877d0e2 n/a (code + 0x4ef90e2)
                                                 #3  0x000055773877db28 n/a (code + 0x4ef9b28)
                                                 #4  0x00005577387575d8 n/a (code + 0x4ed35d8)
                                                 #5  0x00005577387580f2 n/a (code + 0x4ed40f2)
                                                 #6  0x0000557738757d5d n/a (code + 0x4ed3d5d)
                                                 #7  0x0000557738757c71 n/a (code + 0x4ed3c71)
                                                 #8  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6049:
                                                 #0  0x00007fcf6aa13dc6 epoll_wait (libc.so.6 + 0x107dc6)
                                                 #1  0x00005577388c08d4 n/a (code + 0x503c8d4)
                                                 #2  0x00005577388be5ff n/a (code + 0x503a5ff)
                                                 #3  0x0000557738790b7a n/a (code + 0x4f0cb7a)
                                                 #4  0x000055773873f96c n/a (code + 0x4ebb96c)
                                                 #5  0x0000557738702f18 n/a (code + 0x4e7ef18)
                                                 #6  0x000055773875e748 n/a (code + 0x4eda748)
                                                 #7  0x00005577387493bd n/a (code + 0x4ec53bd)
                                                 #8  0x000055773875e8e1 n/a (code + 0x4eda8e1)
                                                 #9  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #10 0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #11 0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6055:
                                                 #0  0x00007fcf6aa13dc6 epoll_wait (libc.so.6 + 0x107dc6)
                                                 #1  0x000055773581688b n/a (code + 0x1f9288b)
                                                 #2  0x0000557735808320 uv_run (code + 0x1f84320)
                                                 #3  0x000055773c37a472 n/a (code + 0x8af6472)
                                                 #4  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6051:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9914bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                                                 #2  0x000055773877d0e2 n/a (code + 0x4ef90e2)
                                                 #3  0x000055773877db28 n/a (code + 0x4ef9b28)
                                                 #4  0x00005577387575d8 n/a (code + 0x4ed35d8)
                                                 #5  0x00005577387580f2 n/a (code + 0x4ed40f2)
                                                 #6  0x0000557738757d5d n/a (code + 0x4ed3d5d)
                                                 #7  0x0000557738757c71 n/a (code + 0x4ed3c71)
                                                 #8  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6058:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9911d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x0000557735813cc9 uv_cond_wait (code + 0x1f8fcc9)
                                                 #3  0x000055773c37822e n/a (code + 0x8af422e)
                                                 #4  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6052:
                                                 #0  0x00007fcf6aa13dc6 epoll_wait (libc.so.6 + 0x107dc6)
                                                 #1  0x00005577388c08d4 n/a (code + 0x503c8d4)
                                                 #2  0x00005577388be5ff n/a (code + 0x503a5ff)
                                                 #3  0x0000557738790acb n/a (code + 0x4f0cacb)
                                                 #4  0x000055773873f96c n/a (code + 0x4ebb96c)
                                                 #5  0x0000557738702f18 n/a (code + 0x4e7ef18)
                                                 #6  0x000055773875e748 n/a (code + 0x4eda748)
                                                 #7  0x000055773789f0bf n/a (code + 0x401b0bf)
                                                 #8  0x000055773875e8e1 n/a (code + 0x4eda8e1)
                                                 #9  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #10 0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #11 0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6054:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9911d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x000055773877cfa1 n/a (code + 0x4ef8fa1)
                                                 #3  0x000055773877d73a n/a (code + 0x4ef973a)
                                                 #4  0x00005577386e0e4b n/a (code + 0x4e5ce4b)
                                                 #5  0x000055773873f96c n/a (code + 0x4ebb96c)
                                                 #6  0x0000557738702f18 n/a (code + 0x4e7ef18)
                                                 #7  0x000055773875e748 n/a (code + 0x4eda748)
                                                 #8  0x000055773875e8e1 n/a (code + 0x4eda8e1)
                                                 #9  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #10 0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #11 0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6056:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9911d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x0000557735813cc9 uv_cond_wait (code + 0x1f8fcc9)
                                                 #3  0x000055773c37822e n/a (code + 0x8af422e)
                                                 #4  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6053:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9914bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                                                 #2  0x000055773877d0e2 n/a (code + 0x4ef90e2)
                                                 #3  0x000055773877db28 n/a (code + 0x4ef9b28)
                                                 #4  0x00005577387575d8 n/a (code + 0x4ed35d8)
                                                 #5  0x00005577387580f2 n/a (code + 0x4ed40f2)
                                                 #6  0x0000557738757d5d n/a (code + 0x4ed3d5d)
                                                 #7  0x0000557738757c71 n/a (code + 0x4ed3c71)
                                                 #8  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6057:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9911d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x0000557735813cc9 uv_cond_wait (code + 0x1f8fcc9)
                                                 #3  0x000055773c37822e n/a (code + 0x8af422e)
                                                 #4  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6060:
                                                 #0  0x00007fcf6aa0bd8d syscall (libc.so.6 + 0xffd8d)
                                                 #1  0x00007fcf6bd708bf g_cond_wait (libglib-2.0.so.0 + 0xb78bf)
                                                 #2  0x00007fcf6bce101b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2801b)
                                                 #3  0x00007fcf6bd43c92 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x8ac92)
                                                 #4  0x00007fcf6bd4364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                                                 #5  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #6  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6063:
                                                 #0  0x00007fcf6aa0677f __poll (libc.so.6 + 0xfa77f)
                                                 #1  0x00007fcf6bd16f9e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5df9e)
                                                 #2  0x00007fcf6bd170bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e0bc)
                                                 #3  0x00007fcf13fcf88d dconf_gdbus_worker_thread (libdconfsettings.so + 0xb88d)
                                                 #4  0x00007fcf6bd4364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                                                 #5  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #6  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6079:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9911d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x0000557735813cc9 uv_cond_wait (code + 0x1f8fcc9)
                                                 #3  0x0000557735804a78 n/a (code + 0x1f80a78)
                                                 #4  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6069:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9914bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                                                 #2  0x000055773877d0e2 n/a (code + 0x4ef90e2)
                                                 #3  0x000055773877db28 n/a (code + 0x4ef9b28)
                                                 #4  0x00005577387575d8 n/a (code + 0x4ed35d8)
                                                 #5  0x00005577387580f2 n/a (code + 0x4ed40f2)
                                                 #6  0x0000557738757d5d n/a (code + 0x4ed3d5d)
                                                 #7  0x0000557738757c71 n/a (code + 0x4ed3c71)
                                                 #8  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6062:
                                                 #0  0x00007fcf6aa0bd8d syscall (libc.so.6 + 0xffd8d)
                                                 #1  0x00007fcf6bd709fc g_cond_wait_until (libglib-2.0.so.0 + 0xb79fc)
                                                 #2  0x00007fcf6bce0ff1 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x27ff1)
                                                 #3  0x00007fcf6bd43ff2 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x8aff2)
                                                 #4  0x00007fcf6bd4364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                                                 #5  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #6  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6081:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9911d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x0000557735813cc9 uv_cond_wait (code + 0x1f8fcc9)
                                                 #3  0x0000557735804a78 n/a (code + 0x1f80a78)
                                                 #4  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6067:
                                                 #0  0x00007fcf6aa13dc6 epoll_wait (libc.so.6 + 0x107dc6)
                                                 #1  0x00005577388c08d4 n/a (code + 0x503c8d4)
                                                 #2  0x00005577388be5ff n/a (code + 0x503a5ff)
                                                 #3  0x0000557738790b7a n/a (code + 0x4f0cb7a)
                                                 #4  0x000055773873f96c n/a (code + 0x4ebb96c)
                                                 #5  0x0000557738702f18 n/a (code + 0x4e7ef18)
                                                 #6  0x000055773875e748 n/a (code + 0x4eda748)
                                                 #7  0x000055773875e8e1 n/a (code + 0x4eda8e1)
                                                 #8  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6070:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9914bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                                                 #2  0x000055773877d0e2 n/a (code + 0x4ef90e2)
                                                 #3  0x000055773877db28 n/a (code + 0x4ef9b28)
                                                 #4  0x00005577387575d8 n/a (code + 0x4ed35d8)
                                                 #5  0x00005577387580f2 n/a (code + 0x4ed40f2)
                                                 #6  0x0000557738757d5d n/a (code + 0x4ed3d5d)
                                                 #7  0x0000557738757c71 n/a (code + 0x4ed3c71)
                                                 #8  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6059:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a999a70 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0x8da70)
                                                 #2  0x0000557735813b00 uv_sem_wait (code + 0x1f8fb00)
                                                 #3  0x000055773c3eecdd n/a (code + 0x8b6acdd)
                                                 #4  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6061:
                                                 #0  0x00007fcf6aa0677f __poll (libc.so.6 + 0xfa77f)
                                                 #1  0x00007fcf6bd16f9e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5df9e)
                                                 #2  0x00007fcf6bd170bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e0bc)
                                                 #3  0x00007fcf6bd17101 glib_worker_main (libglib-2.0.so.0 + 0x5e101)
                                                 #4  0x00007fcf6bd4364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                                                 #5  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #6  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6064:
                                                 #0  0x00007fcf6aa0677f __poll (libc.so.6 + 0xfa77f)
                                                 #1  0x00007fcf6bd16f9e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5df9e)
                                                 #2  0x00007fcf6bd172df g_main_loop_run (libglib-2.0.so.0 + 0x5e2df)
                                                 #3  0x00007fcf6bbf0986 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x122986)
                                                 #4  0x00007fcf6bd4364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                                                 #5  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #6  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6068:
                                                 #0  0x00007fcf6aa0274c read (libc.so.6 + 0xf674c)
                                                 #1  0x0000557735997b7e n/a (code + 0x2113b7e)
                                                 #2  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #3  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #4  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6073:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9914bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                                                 #2  0x000055773877d0e2 n/a (code + 0x4ef90e2)
                                                 #3  0x000055773877db28 n/a (code + 0x4ef9b28)
                                                 #4  0x00005577387575d8 n/a (code + 0x4ed35d8)
                                                 #5  0x00005577387580f2 n/a (code + 0x4ed40f2)
                                                 #6  0x0000557738757dbd n/a (code + 0x4ed3dbd)
                                                 #7  0x0000557738757c7b n/a (code + 0x4ed3c7b)
                                                 #8  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6076:
                                                 #0  0x00007fcf6aa13dc6 epoll_wait (libc.so.6 + 0x107dc6)
                                                 #1  0x00005577359a5b7d n/a (code + 0x2121b7d)
                                                 #2  0x00005577359718f7 n/a (code + 0x20ed8f7)
                                                 #3  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #4  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6082:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9911d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x0000557735813cc9 uv_cond_wait (code + 0x1f8fcc9)
                                                 #3  0x0000557735804a78 n/a (code + 0x1f80a78)
                                                 #4  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6157:
                                                 #0  0x00007fcf6aa08f2c __select (libc.so.6 + 0xfcf2c)
                                                 #1  0x00007fcf0ac2c4d7 _ZN15vscode_keyboard15ListenToXEventsEPv (keymapping.node + 0xd4d7)
                                                 #2  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #3  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6074:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9911d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x000055773877cfa1 n/a (code + 0x4ef8fa1)
                                                 #3  0x00005577398a92aa n/a (code + 0x60252aa)
                                                 #4  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #5  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #6  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6148:
                                                 #0  0x00007fcf6aa13dc6 epoll_wait (libc.so.6 + 0x107dc6)
                                                 #1  0x00005577388c08d4 n/a (code + 0x503c8d4)
                                                 #2  0x00005577388be5ff n/a (code + 0x503a5ff)
                                                 #3  0x0000557738790b7a n/a (code + 0x4f0cb7a)
                                                 #4  0x000055773873f96c n/a (code + 0x4ebb96c)
                                                 #5  0x0000557738702f18 n/a (code + 0x4e7ef18)
                                                 #6  0x000055773875e748 n/a (code + 0x4eda748)
                                                 #7  0x000055773875e8e1 n/a (code + 0x4eda8e1)
                                                 #8  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6075:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9911d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x000055773877cfa1 n/a (code + 0x4ef8fa1)
                                                 #3  0x000055773877d73a n/a (code + 0x4ef973a)
                                                 #4  0x00005577386e0e4b n/a (code + 0x4e5ce4b)
                                                 #5  0x000055773873f96c n/a (code + 0x4ebb96c)
                                                 #6  0x0000557738702f18 n/a (code + 0x4e7ef18)
                                                 #7  0x000055773875e748 n/a (code + 0x4eda748)
                                                 #8  0x000055773875e8e1 n/a (code + 0x4eda8e1)
                                                 #9  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #10 0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #11 0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6072:
                                                 #0  0x00007fcf6aa0677f __poll (libc.so.6 + 0xfa77f)
                                                 #1  0x0000557738784a81 n/a (code + 0x4f00a81)
                                                 #2  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #3  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #4  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6065:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9914bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                                                 #2  0x000055773877d0e2 n/a (code + 0x4ef90e2)
                                                 #3  0x000055773877db28 n/a (code + 0x4ef9b28)
                                                 #4  0x00005577387575d8 n/a (code + 0x4ed35d8)
                                                 #5  0x00005577387580f2 n/a (code + 0x4ed40f2)
                                                 #6  0x0000557738757d8d n/a (code + 0x4ed3d8d)
                                                 #7  0x0000557738757c85 n/a (code + 0x4ed3c85)
                                                 #8  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6080:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9911d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                                                 #2  0x0000557735813cc9 uv_cond_wait (code + 0x1f8fcc9)
                                                 #3  0x0000557735804a78 n/a (code + 0x1f80a78)
                                                 #4  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #5  0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6071:
                                                 #0  0x00007fcf6a98e9e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                                                 #1  0x00007fcf6a9914bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                                                 #2  0x000055773877d0e2 n/a (code + 0x4ef90e2)
                                                 #3  0x000055773877db28 n/a (code + 0x4ef9b28)
                                                 #4  0x00005577387575d8 n/a (code + 0x4ed35d8)
                                                 #5  0x0000557738757ee7 n/a (code + 0x4ed3ee7)
                                                 #6  0x0000557738757d5d n/a (code + 0x4ed3d5d)
                                                 #7  0x0000557738757c71 n/a (code + 0x4ed3c71)
                                                 #8  0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #9  0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #10 0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)

                                                 Stack trace of thread 6110:
                                                 #0  0x00007fcf6aa07387 fallocate64 (libc.so.6 + 0xfb387)
                                                 #1  0x000055773877657d n/a (code + 0x4ef257d)
                                                 #2  0x0000557738793fd5 n/a (code + 0x4f0ffd5)
                                                 #3  0x00005577386dd9f8 n/a (code + 0x4e599f8)
                                                 #4  0x00005577386e0a6c n/a (code + 0x4e5ca6c)
                                                 #5  0x0000557735bd28ff n/a (code + 0x234e8ff)
                                                 #6  0x0000557735bdbeb0 n/a (code + 0x2357eb0)
                                                 #7  0x0000557735bb8d63 n/a (code + 0x2334d63)
                                                 #8  0x0000557738d6b342 n/a (code + 0x54e7342)
                                                 #9  0x0000557738d6afc6 n/a (code + 0x54e6fc6)
                                                 #10 0x0000557738d6af24 n/a (code + 0x54e6f24)
                                                 #11 0x000055773a120e24 n/a (code + 0x689ce24)
                                                 #12 0x00005577378f9dc2 n/a (code + 0x4075dc2)
                                                 #13 0x00005577378f9480 n/a (code + 0x4075480)
                                                 #14 0x00005577378fa83a n/a (code + 0x407683a)
                                                 #15 0x0000557738b19f28 n/a (code + 0x5295f28)
                                                 #16 0x0000557738b1db66 n/a (code + 0x5299b66)
                                                 #17 0x0000557738720f46 n/a (code + 0x4e9cf46)
                                                 #18 0x0000557738750106 n/a (code + 0x4ecc106)
                                                 #19 0x000055773874f80a n/a (code + 0x4ecb80a)
                                                 #20 0x000055773874f56e n/a (code + 0x4ecb56e)
                                                 #21 0x0000557738758015 n/a (code + 0x4ed4015)
                                                 #22 0x0000557738757d8d n/a (code + 0x4ed3d8d)
                                                 #23 0x0000557738757c85 n/a (code + 0x4ed3c85)
                                                 #24 0x00005577387815b4 n/a (code + 0x4efd5b4)
                                                 #25 0x00007fcf6a991dd4 start_thread (libc.so.6 + 0x85dd4)
                                                 #26 0x00007fcf6aa139b0 __clone3 (libc.so.6 + 0x1079b0)
                                                 ELF object binary architecture: AMD x86-64
```

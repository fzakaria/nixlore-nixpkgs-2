From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tilix doesn't build
Date: Tue, 08 Sep 2020 04:40:15 +0000
Message-ID: <97420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97420
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

**To Reproduce**
Steps to reproduce the behavior:
1. cd ~/nixpkgs
2. nix-build -A tilix

  log
```
❯ rg -C 25 -i error tilix.log
CC      libavfilter/vf_mcdeint.o
cp src/core/sys/windows/accctrl.d import/core/sys/windows/accctrl.d
cp src/core/sys/windows/aclapi.d import/core/sys/windows/aclapi.d
cp src/core/sys/windows/aclui.d import/core/sys/windows/aclui.d
cp src/core/sys/windows/basetsd.d import/core/sys/windows/basetsd.d
cp src/core/sys/windows/basetyps.d import/core/sys/windows/basetyps.d
cp src/core/sys/windows/cderr.d import/core/sys/windows/cderr.d
cp src/core/sys/windows/cguid.d import/core/sys/windows/cguid.d
cp src/core/sys/windows/com.d import/core/sys/windows/com.d
cp src/core/sys/windows/comcat.d import/core/sys/windows/comcat.d
cp src/core/sys/windows/commctrl.d import/core/sys/windows/commctrl.d
cp src/core/sys/windows/commdlg.d import/core/sys/windows/commdlg.d
cp src/core/sys/windows/core.d import/core/sys/windows/core.d
cp src/core/sys/windows/cpl.d import/core/sys/windows/cpl.d
cp src/core/sys/windows/cplext.d import/core/sys/windows/cplext.d
cp src/core/sys/windows/custcntl.d import/core/sys/windows/custcntl.d
cp src/core/sys/windows/dbghelp.d import/core/sys/windows/dbghelp.d
cp src/core/sys/windows/dbghelp_types.d import/core/sys/windows/dbghelp_types.d
cp src/core/sys/windows/dbt.d import/core/sys/windows/dbt.d
cp src/core/sys/windows/dde.d import/core/sys/windows/dde.d
cp src/core/sys/windows/ddeml.d import/core/sys/windows/ddeml.d
cp src/core/sys/windows/dhcpcsdk.d import/core/sys/windows/dhcpcsdk.d
cp src/core/sys/windows/dlgs.d import/core/sys/windows/dlgs.d
cp src/core/sys/windows/dll.d import/core/sys/windows/dll.d
cp src/core/sys/windows/docobj.d import/core/sys/windows/docobj.d
cp src/core/sys/windows/errorrep.d import/core/sys/windows/errorrep.d
cp src/core/sys/windows/exdisp.d import/core/sys/windows/exdisp.d
cp src/core/sys/windows/exdispid.d import/core/sys/windows/exdispid.d
cp src/core/sys/windows/httpext.d import/core/sys/windows/httpext.d
cp src/core/sys/windows/idispids.d import/core/sys/windows/idispids.d
cp src/core/sys/windows/imagehlp.d import/core/sys/windows/imagehlp.d
cp src/core/sys/windows/imm.d import/core/sys/windows/imm.d
cp src/core/sys/windows/intshcut.d import/core/sys/windows/intshcut.d
cp src/core/sys/windows/ipexport.d import/core/sys/windows/ipexport.d
cp src/core/sys/windows/iphlpapi.d import/core/sys/windows/iphlpapi.d
cp src/core/sys/windows/ipifcons.d import/core/sys/windows/ipifcons.d
cp src/core/sys/windows/iprtrmib.d import/core/sys/windows/iprtrmib.d
cp src/core/sys/windows/iptypes.d import/core/sys/windows/iptypes.d
cp src/core/sys/windows/isguids.d import/core/sys/windows/isguids.d
libavfilter/vf_mcdeint.c: In function 'filter_frame':
libavfilter/vf_mcdeint.c:189:5: warning: 'avcodec_encode_video2' is deprecated [-Wdeprecated-declarations]
  189 |     ret = avcodec_encode_video2(mcdeint->enc_ctx, &pkt, inpic, &got_frame);
      |     ^~~
In file included from libavfilter/vf_mcdeint.c:54:
./libavcodec/avcodec.h:3691:5: note: declared here
 3691 | int avcodec_encode_video2(AVCodecContext *avctx, AVPacket *avpkt,
      |     ^~~~~~~~~~~~~~~~~~~~~
libavfilter/vf_mcdeint.c:193:5: warning: 'coded_frame' is deprecated [-Wdeprecated-declarations]
  193 |     frame_dec = mcdeint->enc_ctx->coded_frame;
      |     ^~~~~~~~~
In file included from libavfilter/vf_mcdeint.c:54:
--
cp src/core/sys/windows/ntsecpkg.d import/core/sys/windows/ntsecpkg.d
cp src/core/sys/windows/oaidl.d import/core/sys/windows/oaidl.d
cp src/core/sys/windows/objbase.d import/core/sys/windows/objbase.d
CC      libavfilter/vf_median.o
cp src/core/sys/windows/objfwd.d import/core/sys/windows/objfwd.d
cp src/core/sys/windows/objidl.d import/core/sys/windows/objidl.d
cp src/core/sys/windows/objsafe.d import/core/sys/windows/objsafe.d
cp src/core/sys/windows/ocidl.d import/core/sys/windows/ocidl.d
cp src/core/sys/windows/odbcinst.d import/core/sys/windows/odbcinst.d
cp src/core/sys/windows/ole.d import/core/sys/windows/ole.d
cp src/core/sys/windows/ole2.d import/core/sys/windows/ole2.d
cp src/core/sys/windows/ole2ver.d import/core/sys/windows/ole2ver.d
cp src/core/sys/windows/oleacc.d import/core/sys/windows/oleacc.d
cp src/core/sys/windows/oleauto.d import/core/sys/windows/oleauto.d
cp src/core/sys/windows/olectl.d import/core/sys/windows/olectl.d
cp src/core/sys/windows/olectlid.d import/core/sys/windows/olectlid.d
cp src/core/sys/windows/oledlg.d import/core/sys/windows/oledlg.d
cp src/core/sys/windows/oleidl.d import/core/sys/windows/oleidl.d
cp src/core/sys/windows/pbt.d import/core/sys/windows/pbt.d
cp src/core/sys/windows/powrprof.d import/core/sys/windows/powrprof.d
cp src/core/sys/windows/prsht.d import/core/sys/windows/prsht.d
cp src/core/sys/windows/psapi.d import/core/sys/windows/psapi.d
cp src/core/sys/windows/rapi.d import/core/sys/windows/rapi.d
cp src/core/sys/windows/ras.d import/core/sys/windows/ras.d
cp src/core/sys/windows/rasdlg.d import/core/sys/windows/rasdlg.d
cp src/core/sys/windows/raserror.d import/core/sys/windows/raserror.d
cp src/core/sys/windows/rassapi.d import/core/sys/windows/rassapi.d
cp src/core/sys/windows/reason.d import/core/sys/windows/reason.d
cp src/core/sys/windows/regstr.d import/core/sys/windows/regstr.d
cp src/core/sys/windows/richedit.d import/core/sys/windows/richedit.d
cp src/core/sys/windows/richole.d import/core/sys/windows/richole.d
cp src/core/sys/windows/rpc.d import/core/sys/windows/rpc.d
cp src/core/sys/windows/rpcdce.d import/core/sys/windows/rpcdce.d
cp src/core/sys/windows/rpcdce2.d import/core/sys/windows/rpcdce2.d
cp src/core/sys/windows/rpcdcep.d import/core/sys/windows/rpcdcep.d
cp src/core/sys/windows/rpcndr.d import/core/sys/windows/rpcndr.d
cp src/core/sys/windows/rpcnsi.d import/core/sys/windows/rpcnsi.d
cp src/core/sys/windows/rpcnsip.d import/core/sys/windows/rpcnsip.d
cp src/core/sys/windows/rpcnterr.d import/core/sys/windows/rpcnterr.d
cp src/core/sys/windows/schannel.d import/core/sys/windows/schannel.d
cp src/core/sys/windows/sdkddkver.d import/core/sys/windows/sdkddkver.d
cp src/core/sys/windows/secext.d import/core/sys/windows/secext.d
cp src/core/sys/windows/security.d import/core/sys/windows/security.d
cp src/core/sys/windows/servprov.d import/core/sys/windows/servprov.d
cp src/core/sys/windows/setupapi.d import/core/sys/windows/setupapi.d
cp src/core/sys/windows/shellapi.d import/core/sys/windows/shellapi.d
cp src/core/sys/windows/shldisp.d import/core/sys/windows/shldisp.d
cp src/core/sys/windows/shlguid.d import/core/sys/windows/shlguid.d
cp src/core/sys/windows/shlobj.d import/core/sys/windows/shlobj.d
cp src/core/sys/windows/shlwapi.d import/core/sys/windows/shlwapi.d
cp src/core/sys/windows/snmp.d import/core/sys/windows/snmp.d
cp src/core/sys/windows/sql.d import/core/sys/windows/sql.d
cp src/core/sys/windows/sqlext.d import/core/sys/windows/sqlext.d
cp src/core/sys/windows/sqltypes.d import/core/sys/windows/sqltypes.d
cp src/core/sys/windows/sqlucode.d import/core/sys/windows/sqlucode.d
cp src/core/sys/windows/sspi.d import/core/sys/windows/sspi.d
cp src/core/sys/windows/stacktrace.d import/core/sys/windows/stacktrace.d
cp src/core/sys/windows/stat.d import/core/sys/windows/stat.d
cp src/core/sys/windows/subauth.d import/core/sys/windows/subauth.d
cp src/core/sys/windows/threadaux.d import/core/sys/windows/threadaux.d
cp src/core/sys/windows/tlhelp32.d import/core/sys/windows/tlhelp32.d
cp src/core/sys/windows/tmschema.d import/core/sys/windows/tmschema.d
cp src/core/sys/windows/unknwn.d import/core/sys/windows/unknwn.d
cp src/core/sys/windows/uuid.d import/core/sys/windows/uuid.d
cp src/core/sys/windows/vfw.d import/core/sys/windows/vfw.d
cp src/core/sys/windows/w32api.d import/core/sys/windows/w32api.d
cp src/core/sys/windows/winbase.d import/core/sys/windows/winbase.d
cp src/core/sys/windows/winber.d import/core/sys/windows/winber.d
cp src/core/sys/windows/wincon.d import/core/sys/windows/wincon.d
cp src/core/sys/windows/wincrypt.d import/core/sys/windows/wincrypt.d
cp src/core/sys/windows/windef.d import/core/sys/windows/windef.d
cp src/core/sys/windows/windows.d import/core/sys/windows/windows.d
cp src/core/sys/windows/winerror.d import/core/sys/windows/winerror.d
cp src/core/sys/windows/wingdi.d import/core/sys/windows/wingdi.d
cp src/core/sys/windows/winhttp.d import/core/sys/windows/winhttp.d
cp src/core/sys/windows/wininet.d import/core/sys/windows/wininet.d
cp src/core/sys/windows/winioctl.d import/core/sys/windows/winioctl.d
cp src/core/sys/windows/winldap.d import/core/sys/windows/winldap.d
cp src/core/sys/windows/winnetwk.d import/core/sys/windows/winnetwk.d
cp src/core/sys/windows/winnls.d import/core/sys/windows/winnls.d
cp src/core/sys/windows/winnt.d import/core/sys/windows/winnt.d
cp src/core/sys/windows/winperf.d import/core/sys/windows/winperf.d
cp src/core/sys/windows/winreg.d import/core/sys/windows/winreg.d
cp src/core/sys/windows/winsock2.d import/core/sys/windows/winsock2.d
cp src/core/sys/windows/winspool.d import/core/sys/windows/winspool.d
cp src/core/sys/windows/winsvc.d import/core/sys/windows/winsvc.d
cp src/core/sys/windows/winuser.d import/core/sys/windows/winuser.d
cp src/core/sys/windows/winver.d import/core/sys/windows/winver.d
cp src/core/sys/windows/wtsapi32.d import/core/sys/windows/wtsapi32.d
cp src/core/sys/windows/wtypes.d import/core/sys/windows/wtypes.d
cp src/core/thread/fiber.d import/core/thread/fiber.d
cp src/core/thread/osthread.d import/core/thread/osthread.d
cp src/core/thread/package.d import/core/thread/package.d
cp src/etc/linux/memoryerror.d import/etc/linux/memoryerror.d
gcc -c -m64 -fPIC -DHAVE_UNISTD_H -O3 src/core/stdc/errno.c -ogenerated/linux/release/64/errno_c.o
gcc -c -m64 -fPIC -DHAVE_UNISTD_H -O3 src/core/threadasm.S -ogenerated/linux/release/64/threadasm.o
/build/dmd/generated/linux/release/64/dmd -c -fPIC -ofgenerated/linux/release/64/libdruntime.so.o -conf= -Isrc -Iimport -w -de -dip1000 -preview=fieldwise -m64 -fPIC  -O -release -inline  -version=Shared -fPIC -version=Shared -fPIC src/object.d src/core/atomic.d src/core/attribute.d src/core/bitop.d src/core/checkedint.d src/core/cpuid.d src/core/demangle.d src/core/exception.d src/core/lifetime.d src/core/math.d src/core/memory.d src/core/runtime.d src/core/simd.d src/core/time.d src/core/vararg.d src/core/volatile.d src/core/gc/config.d src/core/gc/gcinterface.d src/core/gc/registry.d src/core/internal/abort.d src/core/internal/atomic.d src/core/internal/attributes.d src/core/internal/convert.d src/core/internal/dassert.d src/core/internal/destruction.d src/core/internal/entrypoint.d src/core/internal/execinfo.d src/core/internal/hash.d src/core/internal/moving.d src/core/internal/parseoptions.d src/core/internal/postblit.d src/core/internal/spinlock.d src/core/internal/string.d src/core/internal/switch_.d src/core/internal/traits.d src/core/internal/utf.d src/core/internal/lifetime.d src/core/internal/array/appending.d src/core/internal/array/comparison.d src/core/internal/array/construction.d src/core/internal/array/equality.d src/core/internal/array/casting.d src/core/internal/array/capacity.d src/core/internal/array/concatenation.d src/core/internal/array/operations.d src/core/internal/array/utils.d src/core/internal/elf/dl.d src/core/internal/elf/io.d src/core/internal/util/array.d src/core/stdc/assert_.d src/core/stdc/complex.d src/core/stdc/config.d src/core/stdc/ctype.d src/core/stdc/errno.d src/core/stdc/fenv.d src/core/stdc/float_.d src/core/stdc/inttypes.d src/core/stdc/limits.d src/core/stdc/locale.d src/core/stdc/math.d src/core/stdc/signal.d src/core/stdc/stdarg.d src/core/stdc/stddef.d src/core/stdc/stdint.d src/core/stdc/stdio.d src/core/stdc/stdlib.d src/core/stdc/string.d src/core/stdc/tgmath.d src/core/stdc/time.d src/core/stdc/wchar_.d src/core/stdc/wctype.d src/core/stdcpp/allocator.d src/core/stdcpp/array.d src/core/stdcpp/exception.d src/core/stdcpp/memory.d src/core/stdcpp/new_.d src/core/stdcpp/string.d src/core/stdcpp/string_view.d src/core/stdcpp/type_traits.d src/core/stdcpp/vector.d src/core/stdcpp/xutility.d src/core/sync/barrier.d src/core/sync/condition.d src/core/sync/config.d src/core/sync/exception.d src/core/sync/event.d src/core/sync/mutex.d src/core/sync/rwmutex.d src/core/sync/semaphore.d src/core/sys/bionic/err.d src/core/sys/bionic/fcntl.d src/core/sys/bionic/string.d src/core/sys/bionic/unistd.d src/core/sys/darwin/crt_externs.d src/core/sys/darwin/dlfcn.d src/core/sys/darwin/err.d src/core/sys/darwin/execinfo.d src/core/sys/darwin/pthread.d src/core/sys/darwin/string.d src/core/sys/darwin/mach/dyld.d src/core/sys/darwin/mach/getsect.d src/core/sys/darwin/mach/kern_return.d src/core/sys/darwin/mach/loader.d src/core/sys/darwin/mach/port.d src/core/sys/darwin/mach/semaphore.d src/core/sys/darwin/mach/thread_act.d src/core/sys/darwin/netinet/in_.d src/core/sys/darwin/sys/cdefs.d src/core/sys/darwin/sys/event.d src/core/sys/darwin/sys/mman.d src/core/sys/freebsd/dlfcn.d src/core/sys/freebsd/err.d src/core/sys/freebsd/execinfo.d src/core/sys/freebsd/netinet/in_.d src/core/sys/freebsd/pthread_np.d src/core/sys/freebsd/string.d src/core/sys/freebsd/time.d src/core/sys/freebsd/unistd.d src/core/sys/freebsd/sys/_bitset.d src/core/sys/freebsd/sys/_cpuset.d src/core/sys/freebsd/sys/cdefs.d src/core/sys/freebsd/sys/elf_common.d src/core/sys/freebsd/sys/elf.d src/core/sys/freebsd/sys/elf32.d src/core/sys/freebsd/sys/elf64.d src/core/sys/freebsd/sys/event.d src/core/sys/freebsd/sys/link_elf.d src/core/sys/freebsd/sys/mman.d src/core/sys/freebsd/sys/mount.d src/core/sys/dragonflybsd/dlfcn.d src/core/sys/dragonflybsd/err.d src/core/sys/dragonflybsd/execinfo.d src/core/sys/dragonflybsd/netinet/in_.d src/core/sys/dragonflybsd/pthread_np.d src/core/sys/dragonflybsd/string.d src/core/sys/dragonflybsd/time.d src/core/sys/dragonflybsd/sys/_bitset.d src/core/sys/dragonflybsd/sys/_cpuset.d src/core/sys/dragonflybsd/sys/cdefs.d src/core/sys/dragonflybsd/sys/elf.d src/core/sys/dragonflybsd/sys/elf32.d src/core/sys/dragonflybsd/sys/elf64.d src/core/sys/dragonflybsd/sys/elf_common.d src/core/sys/dragonflybsd/sys/event.d src/core/sys/dragonflybsd/sys/link_elf.d src/core/sys/dragonflybsd/sys/mman.d src/core/sys/dragonflybsd/sys/socket.d src/core/sys/linux/config.d src/core/sys/linux/dlfcn.d src/core/sys/linux/elf.d src/core/sys/linux/epoll.d src/core/sys/linux/err.d src/core/sys/linux/errno.d src/core/sys/linux/execinfo.d src/core/sys/linux/fcntl.d src/core/sys/linux/ifaddrs.d src/core/sys/linux/link.d src/core/sys/linux/sched.d src/core/sys/linux/stdio.d src/core/sys/linux/string.d src/core/sys/linux/termios.d src/core/sys/linux/time.d src/core/sys/linux/timerfd.d src/core/sys/linux/tipc.d src/core/sys/linux/unistd.d src/core/sys/linux/netinet/in_.d src/core/sys/linux/netinet/tcp.d src/core/sys/linux/sys/auxv.d src/core/sys/linux/sys/eventfd.d src/core/sys/linux/sys/file.d src/core/sys/linux/sys/inotify.d src/core/sys/linux/sys/mman.d src/core/sys/linux/sys/signalfd.d src/core/sys/linux/sys/socket.d src/core/sys/linux/sys/sysinfo.d src/core/sys/linux/sys/xattr.d src/core/sys/linux/sys/time.d src/core/sys/linux/sys/prctl.d src/core/sys/netbsd/dlfcn.d src/core/sys/netbsd/err.d src/core/sys/netbsd/execinfo.d src/core/sys/netbsd/string.d src/core/sys/netbsd/time.d src/core/sys/netbsd/sys/elf.d src/core/sys/netbsd/sys/elf32.d src/core/sys/netbsd/sys/elf64.d src/core/sys/netbsd/sys/elf_common.d src/core/sys/netbsd/sys/event.d src/core/sys/netbsd/sys/featuretest.d src/core/sys/netbsd/sys/link_elf.d src/core/sys/netbsd/sys/mman.d src/core/sys/openbsd/dlfcn.d src/core/sys/openbsd/err.d src/core/sys/openbsd/string.d src/core/sys/openbsd/time.d src/core/sys/openbsd/sys/cdefs.d src/core/sys/openbsd/sys/elf.d src/core/sys/openbsd/sys/elf32.d src/core/sys/openbsd/sys/elf64.d src/core/sys/openbsd/sys/elf_common.d src/core/sys/openbsd/sys/link_elf.d src/core/sys/openbsd/sys/mman.d src/core/sys/posix/arpa/inet.d src/core/sys/posix/aio.d src/core/sys/posix/config.d src/core/sys/posix/dirent.d src/core/sys/posix/dlfcn.d src/core/sys/posix/fcntl.d src/core/sys/posix/grp.d src/core/sys/posix/iconv.d src/core/sys/posix/inttypes.d src/core/sys/posix/libgen.d src/core/sys/posix/locale.d src/core/sys/posix/mqueue.d src/core/sys/posix/netdb.d src/core/sys/posix/poll.d src/core/sys/posix/pthread.d src/core/sys/posix/pwd.d src/core/sys/posix/sched.d src/core/sys/posix/semaphore.d src/core/sys/posix/setjmp.d src/core/sys/posix/signal.d src/core/sys/posix/spawn.d src/core/sys/posix/stdio.d src/core/sys/posix/stdlib.d src/core/sys/posix/string.d src/core/sys/posix/strings.d src/core/sys/posix/syslog.d src/core/sys/posix/termios.d src/core/sys/posix/time.d src/core/sys/posix/ucontext.d src/core/sys/posix/unistd.d src/core/sys/posix/utime.d src/core/sys/posix/net/if_.d src/core/sys/posix/netinet/in_.d src/core/sys/posix/netinet/tcp.d src/core/sys/posix/sys/filio.d src/core/sys/posix/sys/ioccom.d src/core/sys/posix/sys/ioctl.d src/core/sys/posix/sys/ipc.d src/core/sys/posix/sys/mman.d src/core/sys/posix/sys/msg.d src/core/sys/posix/sys/resource.d src/core/sys/posix/sys/select.d src/core/sys/posix/sys/shm.d src/core/sys/posix/sys/socket.d src/core/sys/posix/sys/stat.d src/core/sys/posix/sys/statvfs.d src/core/sys/posix/sys/time.d src/core/sys/posix/sys/ttycom.d src/core/sys/posix/sys/types.d src/core/sys/posix/sys/uio.d src/core/sys/posix/sys/un.d src/core/sys/posix/sys/utsname.d src/core/sys/posix/sys/wait.d src/core/sys/solaris/dlfcn.d src/core/sys/solaris/elf.d src/core/sys/solaris/err.d src/core/sys/solaris/execinfo.d src/core/sys/solaris/libelf.d src/core/sys/solaris/link.d src/core/sys/solaris/time.d src/core/sys/solaris/sys/elf.d src/core/sys/solaris/sys/elf_386.d src/core/sys/solaris/sys/elf_amd64.d src/core/sys/solaris/sys/elf_notes.d src/core/sys/solaris/sys/elf_SPARC.d src/core/sys/solaris/sys/elftypes.d src/core/sys/solaris/sys/link.d src/core/sys/solaris/sys/priocntl.d src/core/sys/solaris/sys/procset.d src/core/sys/solaris/sys/types.d src/core/sys/windows/accctrl.d src/core/sys/windows/aclapi.d src/core/sys/windows/aclui.d src/core/sys/windows/basetsd.d src/core/sys/windows/basetyps.d src/core/sys/windows/cderr.d src/core/sys/windows/cguid.d src/core/sys/windows/com.d src/core/sys/windows/comcat.d src/core/sys/windows/commctrl.d src/core/sys/windows/commdlg.d src/core/sys/windows/core.d src/core/sys/windows/cpl.d src/core/sys/windows/cplext.d src/core/sys/windows/custcntl.d src/core/sys/windows/dbghelp.d src/core/sys/windows/dbghelp_types.d src/core/sys/windows/dbt.d src/core/sys/windows/dde.d src/core/sys/windows/ddeml.d src/core/sys/windows/dhcpcsdk.d src/core/sys/windows/dlgs.d src/core/sys/windows/dll.d src/core/sys/windows/docobj.d src/core/sys/windows/errorrep.d src/core/sys/windows/exdisp.d src/core/sys/windows/exdispid.d src/core/sys/windows/httpext.d src/core/sys/windows/idispids.d src/core/sys/windows/imagehlp.d src/core/sys/windows/imm.d src/core/sys/windows/intshcut.d src/core/sys/windows/ipexport.d src/core/sys/windows/iphlpapi.d src/core/sys/windows/ipifcons.d src/core/sys/windows/iprtrmib.d src/core/sys/windows/iptypes.d src/core/sys/windows/isguids.d src/core/sys/windows/lm.d src/core/sys/windows/lmaccess.d src/core/sys/windows/lmalert.d src/core/sys/windows/lmapibuf.d src/core/sys/windows/lmat.d src/core/sys/windows/lmaudit.d src/core/sys/windows/lmbrowsr.d src/core/sys/windows/lmchdev.d src/core/sys/windows/lmconfig.d src/core/sys/windows/lmcons.d src/core/sys/windows/lmerr.d src/core/sys/windows/lmerrlog.d src/core/sys/windows/lmmsg.d src/core/sys/windows/lmremutl.d src/core/sys/windows/lmrepl.d src/core/sys/windows/lmserver.d src/core/sys/windows/lmshare.d src/core/sys/windows/lmsname.d src/core/sys/windows/lmstats.d src/core/sys/windows/lmsvc.d src/core/sys/windows/lmuse.d src/core/sys/windows/lmuseflg.d src/core/sys/windows/lmwksta.d src/core/sys/windows/lzexpand.d src/core/sys/windows/mapi.d src/core/sys/windows/mciavi.d src/core/sys/windows/mcx.d src/core/sys/windows/mgmtapi.d src/core/sys/windows/mmsystem.d src/core/sys/windows/msacm.d src/core/sys/windows/mshtml.d src/core/sys/windows/mswsock.d src/core/sys/windows/nb30.d src/core/sys/windows/nddeapi.d src/core/sys/windows/nspapi.d src/core/sys/windows/ntdef.d src/core/sys/windows/ntdll.d src/core/sys/windows/ntldap.d src/core/sys/windows/ntsecapi.d src/core/sys/windows/ntsecpkg.d src/core/sys/windows/oaidl.d src/core/sys/windows/objbase.d src/core/sys/windows/objfwd.d src/core/sys/windows/objidl.d src/core/sys/windows/objsafe.d src/core/sys/windows/ocidl.d src/core/sys/windows/odbcinst.d src/core/sys/windows/ole.d src/core/sys/windows/ole2.d src/core/sys/windows/ole2ver.d src/core/sys/windows/oleacc.d src/core/sys/windows/oleauto.d src/core/sys/windows/olectl.d src/core/sys/windows/olectlid.d src/core/sys/windows/oledlg.d src/core/sys/windows/oleidl.d src/core/sys/windows/pbt.d src/core/sys/windows/powrprof.d src/core/sys/windows/prsht.d src/core/sys/windows/psapi.d src/core/sys/windows/rapi.d src/core/sys/windows/ras.d src/core/sys/windows/rasdlg.d src/core/sys/windows/raserror.d src/core/sys/windows/rassapi.d src/core/sys/windows/reason.d src/core/sys/windows/regstr.d src/core/sys/windows/richedit.d src/core/sys/windows/richole.d src/core/sys/windows/rpc.d src/core/sys/windows/rpcdce.d src/core/sys/windows/rpcdce2.d src/core/sys/windows/rpcdcep.d src/core/sys/windows/rpcndr.d src/core/sys/windows/rpcnsi.d src/core/sys/windows/rpcnsip.d src/core/sys/windows/rpcnterr.d src/core/sys/windows/schannel.d src/core/sys/windows/sdkddkver.d src/core/sys/windows/secext.d src/core/sys/windows/security.d src/core/sys/windows/servprov.d src/core/sys/windows/setupapi.d src/core/sys/windows/shellapi.d src/core/sys/windows/shldisp.d src/core/sys/windows/shlguid.d src/core/sys/windows/shlobj.d src/core/sys/windows/shlwapi.d src/core/sys/windows/snmp.d src/core/sys/windows/sql.d src/core/sys/windows/sqlext.d src/core/sys/windows/sqltypes.d src/core/sys/windows/sqlucode.d src/core/sys/windows/sspi.d src/core/sys/windows/stacktrace.d src/core/sys/windows/stat.d src/core/sys/windows/subauth.d src/core/sys/windows/threadaux.d src/core/sys/windows/tlhelp32.d src/core/sys/windows/tmschema.d src/core/sys/windows/unknwn.d src/core/sys/windows/uuid.d src/core/sys/windows/vfw.d src/core/sys/windows/w32api.d src/core/sys/windows/winbase.d src/core/sys/windows/winber.d src/core/sys/windows/wincon.d src/core/sys/windows/wincrypt.d src/core/sys/windows/windef.d src/core/sys/windows/windows.d src/core/sys/windows/winerror.d src/core/sys/windows/wingdi.d src/core/sys/windows/winhttp.d src/core/sys/windows/wininet.d src/core/sys/windows/winioctl.d src/core/sys/windows/winldap.d src/core/sys/windows/winnetwk.d src/core/sys/windows/winnls.d src/core/sys/windows/winnt.d src/core/sys/windows/winperf.d src/core/sys/windows/winreg.d src/core/sys/windows/winsock2.d src/core/sys/windows/winspool.d src/core/sys/windows/winsvc.d src/core/sys/windows/winuser.d src/core/sys/windows/winver.d src/core/sys/windows/wtsapi32.d src/core/sys/windows/wtypes.d src/core/thread/fiber.d src/core/thread/osthread.d src/core/thread/package.d src/gc/bits.d src/gc/impl/conservative/gc.d src/gc/os.d src/gc/pooltable.d src/gc/proxy.d src/gc/impl/manual/gc.d src/gc/impl/proto/gc.d src/rt/aApply.d src/rt/aApplyR.d src/rt/aaA.d src/rt/adi.d src/rt/alloca.d src/rt/arrayassign.d src/rt/arraycat.d src/rt/cast_.d src/rt/cmath2.d src/rt/config.d src/rt/cover.d src/rt/critical_.d src/rt/deh.d src/rt/deh_win32.d src/rt/deh_win64_posix.d src/rt/dmain2.d src/rt/dwarfeh.d src/rt/ehalloc.d src/rt/invariant.d src/rt/lifetime.d src/rt/llmath.d src/rt/memory.d src/rt/memset.d src/rt/minfo.d src/rt/monitor_.d src/rt/profilegc.d src/rt/qsort.d src/rt/sections.d src/rt/sections_android.d src/rt/sections_darwin_64.d src/rt/sections_elf_shared.d src/rt/sections_osx_x86.d src/rt/sections_osx_x86_64.d src/rt/sections_solaris.d src/rt/sections_win32.d src/rt/sections_win64.d src/rt/tlsgc.d src/rt/trace.d src/rt/tracegc.d src/rt/unwind.d src/rt/backtrace/dwarf.d src/rt/backtrace/elf.d src/rt/backtrace/macho.d src/rt/util/random.d src/rt/util/typeinfo.d src/rt/util/utility.d src/rt/util/container/array.d src/rt/util/container/common.d src/rt/util/container/hashtab.d src/rt/util/container/treap.d src/rt/typeinfo/ti_Acdouble.d src/rt/typeinfo/ti_Acfloat.d src/rt/typeinfo/ti_Acreal.d src/rt/typeinfo/ti_Adouble.d src/rt/typeinfo/ti_Afloat.d src/rt/typeinfo/ti_Ag.d src/rt/typeinfo/ti_Aint.d src/rt/typeinfo/ti_Along.d src/rt/typeinfo/ti_Areal.d src/rt/typeinfo/ti_Ashort.d src/rt/typeinfo/ti_byte.d src/rt/typeinfo/ti_C.d src/rt/typeinfo/ti_cdouble.d src/rt/typeinfo/ti_cent.d src/rt/typeinfo/ti_cfloat.d src/rt/typeinfo/ti_char.d src/rt/typeinfo/ti_creal.d src/rt/typeinfo/ti_dchar.d src/rt/typeinfo/ti_delegate.d src/rt/typeinfo/ti_double.d src/rt/typeinfo/ti_float.d src/rt/typeinfo/ti_idouble.d src/rt/typeinfo/ti_ifloat.d src/rt/typeinfo/ti_int.d src/rt/typeinfo/ti_ireal.d src/rt/typeinfo/ti_long.d src/rt/typeinfo/ti_n.d src/rt/typeinfo/ti_ptr.d src/rt/typeinfo/ti_real.d src/rt/typeinfo/ti_short.d src/rt/typeinfo/ti_ubyte.d src/rt/typeinfo/ti_ucent.d src/rt/typeinfo/ti_uint.d src/rt/typeinfo/ti_ulong.d src/rt/typeinfo/ti_ushort.d src/rt/typeinfo/ti_void.d src/rt/typeinfo/ti_wchar.d src/etc/linux/memoryerror.d
/build/dmd/generated/linux/release/64/dmd -lib -ofgenerated/linux/release/64/libdruntime.a -Xfdruntime.json -conf= -Isrc -Iimport -w -de -dip1000 -preview=fieldwise -m64 -fPIC  -O -release -inline  src/object.d src/core/atomic.d src/core/attribute.d src/core/bitop.d src/core/checkedint.d src/core/cpuid.d src/core/demangle.d src/core/exception.d src/core/lifetime.d src/core/math.d src/core/memory.d src/core/runtime.d src/core/simd.d src/core/time.d src/core/vararg.d src/core/volatile.d src/core/gc/config.d src/core/gc/gcinterface.d src/core/gc/registry.d src/core/internal/abort.d src/core/internal/atomic.d src/core/internal/attributes.d src/core/internal/convert.d src/core/internal/dassert.d src/core/internal/destruction.d src/core/internal/entrypoint.d src/core/internal/execinfo.d src/core/internal/hash.d src/core/internal/moving.d src/core/internal/parseoptions.d src/core/internal/postblit.d src/core/internal/spinlock.d src/core/internal/string.d src/core/internal/switch_.d src/core/internal/traits.d src/core/internal/utf.d src/core/internal/lifetime.d src/core/internal/array/appending.d src/core/internal/array/comparison.d src/core/internal/array/construction.d src/core/internal/array/equality.d src/core/internal/array/casting.d src/core/internal/array/capacity.d src/core/internal/array/concatenation.d src/core/internal/array/operations.d src/core/internal/array/utils.d src/core/internal/elf/dl.d src/core/internal/elf/io.d src/core/internal/util/array.d src/core/stdc/assert_.d src/core/stdc/complex.d src/core/stdc/config.d src/core/stdc/ctype.d src/core/stdc/errno.d src/core/stdc/fenv.d src/core/stdc/float_.d src/core/stdc/inttypes.d src/core/stdc/limits.d src/core/stdc/locale.d src/core/stdc/math.d src/core/stdc/signal.d src/core/stdc/stdarg.d src/core/stdc/stddef.d src/core/stdc/stdint.d src/core/stdc/stdio.d src/core/stdc/stdlib.d src/core/stdc/string.d src/core/stdc/tgmath.d src/core/stdc/time.d src/core/stdc/wchar_.d src/core/stdc/wctype.d src/core/stdcpp/allocator.d src/core/stdcpp/array.d src/core/stdcpp/exception.d src/core/stdcpp/memory.d src/core/stdcpp/new_.d src/core/stdcpp/string.d src/core/stdcpp/string_view.d src/core/stdcpp/type_traits.d src/core/stdcpp/vector.d src/core/stdcpp/xutility.d src/core/sync/barrier.d src/core/sync/condition.d src/core/sync/config.d src/core/sync/exception.d src/core/sync/event.d src/core/sync/mutex.d src/core/sync/rwmutex.d src/core/sync/semaphore.d src/core/sys/bionic/err.d src/core/sys/bionic/fcntl.d src/core/sys/bionic/string.d src/core/sys/bionic/unistd.d src/core/sys/darwin/crt_externs.d src/core/sys/darwin/dlfcn.d src/core/sys/darwin/err.d src/core/sys/darwin/execinfo.d src/core/sys/darwin/pthread.d src/core/sys/darwin/string.d src/core/sys/darwin/mach/dyld.d src/core/sys/darwin/mach/getsect.d src/core/sys/darwin/mach/kern_return.d src/core/sys/darwin/mach/loader.d src/core/sys/darwin/mach/port.d src/core/sys/darwin/mach/semaphore.d src/core/sys/darwin/mach/thread_act.d src/core/sys/darwin/netinet/in_.d src/core/sys/darwin/sys/cdefs.d src/core/sys/darwin/sys/event.d src/core/sys/darwin/sys/mman.d src/core/sys/freebsd/dlfcn.d src/core/sys/freebsd/err.d src/core/sys/freebsd/execinfo.d src/core/sys/freebsd/netinet/in_.d src/core/sys/freebsd/pthread_np.d src/core/sys/freebsd/string.d src/core/sys/freebsd/time.d src/core/sys/freebsd/unistd.d src/core/sys/freebsd/sys/_bitset.d src/core/sys/freebsd/sys/_cpuset.d src/core/sys/freebsd/sys/cdefs.d src/core/sys/freebsd/sys/elf_common.d src/core/sys/freebsd/sys/elf.d src/core/sys/freebsd/sys/elf32.d src/core/sys/freebsd/sys/elf64.d src/core/sys/freebsd/sys/event.d src/core/sys/freebsd/sys/link_elf.d src/core/sys/freebsd/sys/mman.d src/core/sys/freebsd/sys/mount.d src/core/sys/dragonflybsd/dlfcn.d src/core/sys/dragonflybsd/err.d src/core/sys/dragonflybsd/execinfo.d src/core/sys/dragonflybsd/netinet/in_.d src/core/sys/dragonflybsd/pthread_np.d src/core/sys/dragonflybsd/string.d src/core/sys/dragonflybsd/time.d src/core/sys/dragonflybsd/sys/_bitset.d src/core/sys/dragonflybsd/sys/_cpuset.d src/core/sys/dragonflybsd/sys/cdefs.d src/core/sys/dragonflybsd/sys/elf.d src/core/sys/dragonflybsd/sys/elf32.d src/core/sys/dragonflybsd/sys/elf64.d src/core/sys/dragonflybsd/sys/elf_common.d src/core/sys/dragonflybsd/sys/event.d src/core/sys/dragonflybsd/sys/link_elf.d src/core/sys/dragonflybsd/sys/mman.d src/core/sys/dragonflybsd/sys/socket.d src/core/sys/linux/config.d src/core/sys/linux/dlfcn.d src/core/sys/linux/elf.d src/core/sys/linux/epoll.d src/core/sys/linux/err.d src/core/sys/linux/errno.d src/core/sys/linux/execinfo.d src/core/sys/linux/fcntl.d src/core/sys/linux/ifaddrs.d src/core/sys/linux/link.d src/core/sys/linux/sched.d src/core/sys/linux/stdio.d src/core/sys/linux/string.d src/core/sys/linux/termios.d src/core/sys/linux/time.d src/core/sys/linux/timerfd.d src/core/sys/linux/tipc.d src/core/sys/linux/unistd.d src/core/sys/linux/netinet/in_.d src/core/sys/linux/netinet/tcp.d src/core/sys/linux/sys/auxv.d src/core/sys/linux/sys/eventfd.d src/core/sys/linux/sys/file.d src/core/sys/linux/sys/inotify.d src/core/sys/linux/sys/mman.d src/core/sys/linux/sys/signalfd.d src/core/sys/linux/sys/socket.d src/core/sys/linux/sys/sysinfo.d src/core/sys/linux/sys/xattr.d src/core/sys/linux/sys/time.d src/core/sys/linux/sys/prctl.d src/core/sys/netbsd/dlfcn.d src/core/sys/netbsd/err.d src/core/sys/netbsd/execinfo.d src/core/sys/netbsd/string.d src/core/sys/netbsd/time.d src/core/sys/netbsd/sys/elf.d src/core/sys/netbsd/sys/elf32.d src/core/sys/netbsd/sys/elf64.d src/core/sys/netbsd/sys/elf_common.d src/core/sys/netbsd/sys/event.d src/core/sys/netbsd/sys/featuretest.d src/core/sys/netbsd/sys/link_elf.d src/core/sys/netbsd/sys/mman.d src/core/sys/openbsd/dlfcn.d src/core/sys/openbsd/err.d src/core/sys/openbsd/string.d src/core/sys/openbsd/time.d src/core/sys/openbsd/sys/cdefs.d src/core/sys/openbsd/sys/elf.d src/core/sys/openbsd/sys/elf32.d src/core/sys/openbsd/sys/elf64.d src/core/sys/openbsd/sys/elf_common.d src/core/sys/openbsd/sys/link_elf.d src/core/sys/openbsd/sys/mman.d src/core/sys/posix/arpa/inet.d src/core/sys/posix/aio.d src/core/sys/posix/config.d src/core/sys/posix/dirent.d src/core/sys/posix/dlfcn.d src/core/sys/posix/fcntl.d src/core/sys/posix/grp.d src/core/sys/posix/iconv.d src/core/sys/posix/inttypes.d src/core/sys/posix/libgen.d src/core/sys/posix/locale.d src/core/sys/posix/mqueue.d src/core/sys/posix/netdb.d src/core/sys/posix/poll.d src/core/sys/posix/pthread.d src/core/sys/posix/pwd.d src/core/sys/posix/sched.d src/core/sys/posix/semaphore.d src/core/sys/posix/setjmp.d src/core/sys/posix/signal.d src/core/sys/posix/spawn.d src/core/sys/posix/stdio.d src/core/sys/posix/stdlib.d src/core/sys/posix/string.d src/core/sys/posix/strings.d src/core/sys/posix/syslog.d src/core/sys/posix/termios.d src/core/sys/posix/time.d src/core/sys/posix/ucontext.d src/core/sys/posix/unistd.d src/core/sys/posix/utime.d src/core/sys/posix/net/if_.d src/core/sys/posix/netinet/in_.d src/core/sys/posix/netinet/tcp.d src/core/sys/posix/sys/filio.d src/core/sys/posix/sys/ioccom.d src/core/sys/posix/sys/ioctl.d src/core/sys/posix/sys/ipc.d src/core/sys/posix/sys/mman.d src/core/sys/posix/sys/msg.d src/core/sys/posix/sys/resource.d src/core/sys/posix/sys/select.d src/core/sys/posix/sys/shm.d src/core/sys/posix/sys/socket.d src/core/sys/posix/sys/stat.d src/core/sys/posix/sys/statvfs.d src/core/sys/posix/sys/time.d src/core/sys/posix/sys/ttycom.d src/core/sys/posix/sys/types.d src/core/sys/posix/sys/uio.d src/core/sys/posix/sys/un.d src/core/sys/posix/sys/utsname.d src/core/sys/posix/sys/wait.d src/core/sys/solaris/dlfcn.d src/core/sys/solaris/elf.d src/core/sys/solaris/err.d src/core/sys/solaris/execinfo.d src/core/sys/solaris/libelf.d src/core/sys/solaris/link.d src/core/sys/solaris/time.d src/core/sys/solaris/sys/elf.d src/core/sys/solaris/sys/elf_386.d src/core/sys/solaris/sys/elf_amd64.d src/core/sys/solaris/sys/elf_notes.d src/core/sys/solaris/sys/elf_SPARC.d src/core/sys/solaris/sys/elftypes.d src/core/sys/solaris/sys/link.d src/core/sys/solaris/sys/priocntl.d src/core/sys/solaris/sys/procset.d src/core/sys/solaris/sys/types.d src/core/sys/windows/accctrl.d src/core/sys/windows/aclapi.d src/core/sys/windows/aclui.d src/core/sys/windows/basetsd.d src/core/sys/windows/basetyps.d src/core/sys/windows/cderr.d src/core/sys/windows/cguid.d src/core/sys/windows/com.d src/core/sys/windows/comcat.d src/core/sys/windows/commctrl.d src/core/sys/windows/commdlg.d src/core/sys/windows/core.d src/core/sys/windows/cpl.d src/core/sys/windows/cplext.d src/core/sys/windows/custcntl.d src/core/sys/windows/dbghelp.d src/core/sys/windows/dbghelp_types.d src/core/sys/windows/dbt.d src/core/sys/windows/dde.d src/core/sys/windows/ddeml.d src/core/sys/windows/dhcpcsdk.d src/core/sys/windows/dlgs.d src/core/sys/windows/dll.d src/core/sys/windows/docobj.d src/core/sys/windows/errorrep.d src/core/sys/windows/exdisp.d src/core/sys/windows/exdispid.d src/core/sys/windows/httpext.d src/core/sys/windows/idispids.d src/core/sys/windows/imagehlp.d src/core/sys/windows/imm.d src/core/sys/windows/intshcut.d src/core/sys/windows/ipexport.d src/core/sys/windows/iphlpapi.d src/core/sys/windows/ipifcons.d src/core/sys/windows/iprtrmib.d src/core/sys/windows/iptypes.d src/core/sys/windows/isguids.d src/core/sys/windows/lm.d src/core/sys/windows/lmaccess.d src/core/sys/windows/lmalert.d src/core/sys/windows/lmapibuf.d src/core/sys/windows/lmat.d src/core/sys/windows/lmaudit.d src/core/sys/windows/lmbrowsr.d src/core/sys/windows/lmchdev.d src/core/sys/windows/lmconfig.d src/core/sys/windows/lmcons.d src/core/sys/windows/lmerr.d src/core/sys/windows/lmerrlog.d src/core/sys/windows/lmmsg.d src/core/sys/windows/lmremutl.d src/core/sys/windows/lmrepl.d src/core/sys/windows/lmserver.d src/core/sys/windows/lmshare.d src/core/sys/windows/lmsname.d src/core/sys/windows/lmstats.d src/core/sys/windows/lmsvc.d src/core/sys/windows/lmuse.d src/core/sys/windows/lmuseflg.d src/core/sys/windows/lmwksta.d src/core/sys/windows/lzexpand.d src/core/sys/windows/mapi.d src/core/sys/windows/mciavi.d src/core/sys/windows/mcx.d src/core/sys/windows/mgmtapi.d src/core/sys/windows/mmsystem.d src/core/sys/windows/msacm.d src/core/sys/windows/mshtml.d src/core/sys/windows/mswsock.d src/core/sys/windows/nb30.d src/core/sys/windows/nddeapi.d src/core/sys/windows/nspapi.d src/core/sys/windows/ntdef.d src/core/sys/windows/ntdll.d src/core/sys/windows/ntldap.d src/core/sys/windows/ntsecapi.d src/core/sys/windows/ntsecpkg.d src/core/sys/windows/oaidl.d src/core/sys/windows/objbase.d src/core/sys/windows/objfwd.d src/core/sys/windows/objidl.d src/core/sys/windows/objsafe.d src/core/sys/windows/ocidl.d src/core/sys/windows/odbcinst.d src/core/sys/windows/ole.d src/core/sys/windows/ole2.d src/core/sys/windows/ole2ver.d src/core/sys/windows/oleacc.d src/core/sys/windows/oleauto.d src/core/sys/windows/olectl.d src/core/sys/windows/olectlid.d src/core/sys/windows/oledlg.d src/core/sys/windows/oleidl.d src/core/sys/windows/pbt.d src/core/sys/windows/powrprof.d src/core/sys/windows/prsht.d src/core/sys/windows/psapi.d src/core/sys/windows/rapi.d src/core/sys/windows/ras.d src/core/sys/windows/rasdlg.d src/core/sys/windows/raserror.d src/core/sys/windows/rassapi.d src/core/sys/windows/reason.d src/core/sys/windows/regstr.d src/core/sys/windows/richedit.d src/core/sys/windows/richole.d src/core/sys/windows/rpc.d src/core/sys/windows/rpcdce.d src/core/sys/windows/rpcdce2.d src/core/sys/windows/rpcdcep.d src/core/sys/windows/rpcndr.d src/core/sys/windows/rpcnsi.d src/core/sys/windows/rpcnsip.d src/core/sys/windows/rpcnterr.d src/core/sys/windows/schannel.d src/core/sys/windows/sdkddkver.d src/core/sys/windows/secext.d src/core/sys/windows/security.d src/core/sys/windows/servprov.d src/core/sys/windows/setupapi.d src/core/sys/windows/shellapi.d src/core/sys/windows/shldisp.d src/core/sys/windows/shlguid.d src/core/sys/windows/shlobj.d src/core/sys/windows/shlwapi.d src/core/sys/windows/snmp.d src/core/sys/windows/sql.d src/core/sys/windows/sqlext.d src/core/sys/windows/sqltypes.d src/core/sys/windows/sqlucode.d src/core/sys/windows/sspi.d src/core/sys/windows/stacktrace.d src/core/sys/windows/stat.d src/core/sys/windows/subauth.d src/core/sys/windows/threadaux.d src/core/sys/windows/tlhelp32.d src/core/sys/windows/tmschema.d src/core/sys/windows/unknwn.d src/core/sys/windows/uuid.d src/core/sys/windows/vfw.d src/core/sys/windows/w32api.d src/core/sys/windows/winbase.d src/core/sys/windows/winber.d src/core/sys/windows/wincon.d src/core/sys/windows/wincrypt.d src/core/sys/windows/windef.d src/core/sys/windows/windows.d src/core/sys/windows/winerror.d src/core/sys/windows/wingdi.d src/core/sys/windows/winhttp.d src/core/sys/windows/wininet.d src/core/sys/windows/winioctl.d src/core/sys/windows/winldap.d src/core/sys/windows/winnetwk.d src/core/sys/windows/winnls.d src/core/sys/windows/winnt.d src/core/sys/windows/winperf.d src/core/sys/windows/winreg.d src/core/sys/windows/winsock2.d src/core/sys/windows/winspool.d src/core/sys/windows/winsvc.d src/core/sys/windows/winuser.d src/core/sys/windows/winver.d src/core/sys/windows/wtsapi32.d src/core/sys/windows/wtypes.d src/core/thread/fiber.d src/core/thread/osthread.d src/core/thread/package.d src/gc/bits.d src/gc/impl/conservative/gc.d src/gc/os.d src/gc/pooltable.d src/gc/proxy.d src/gc/impl/manual/gc.d src/gc/impl/proto/gc.d src/rt/aApply.d src/rt/aApplyR.d src/rt/aaA.d src/rt/adi.d src/rt/alloca.d src/rt/arrayassign.d src/rt/arraycat.d src/rt/cast_.d src/rt/cmath2.d src/rt/config.d src/rt/cover.d src/rt/critical_.d src/rt/deh.d src/rt/deh_win32.d src/rt/deh_win64_posix.d src/rt/dmain2.d src/rt/dwarfeh.d src/rt/ehalloc.d src/rt/invariant.d src/rt/lifetime.d src/rt/llmath.d src/rt/memory.d src/rt/memset.d src/rt/minfo.d src/rt/monitor_.d src/rt/profilegc.d src/rt/qsort.d src/rt/sections.d src/rt/sections_android.d src/rt/sections_darwin_64.d src/rt/sections_elf_shared.d src/rt/sections_osx_x86.d src/rt/sections_osx_x86_64.d src/rt/sections_solaris.d src/rt/sections_win32.d src/rt/sections_win64.d src/rt/tlsgc.d src/rt/trace.d src/rt/tracegc.d src/rt/unwind.d src/rt/backtrace/dwarf.d src/rt/backtrace/elf.d src/rt/backtrace/macho.d src/rt/util/random.d src/rt/util/typeinfo.d src/rt/util/utility.d src/rt/util/container/array.d src/rt/util/container/common.d src/rt/util/container/hashtab.d src/rt/util/container/treap.d src/rt/typeinfo/ti_Acdouble.d src/rt/typeinfo/ti_Acfloat.d src/rt/typeinfo/ti_Acreal.d src/rt/typeinfo/ti_Adouble.d src/rt/typeinfo/ti_Afloat.d src/rt/typeinfo/ti_Ag.d src/rt/typeinfo/ti_Aint.d src/rt/typeinfo/ti_Along.d src/rt/typeinfo/ti_Areal.d src/rt/typeinfo/ti_Ashort.d src/rt/typeinfo/ti_byte.d src/rt/typeinfo/ti_C.d src/rt/typeinfo/ti_cdouble.d src/rt/typeinfo/ti_cent.d src/rt/typeinfo/ti_cfloat.d src/rt/typeinfo/ti_char.d src/rt/typeinfo/ti_creal.d src/rt/typeinfo/ti_dchar.d src/rt/typeinfo/ti_delegate.d src/rt/typeinfo/ti_double.d src/rt/typeinfo/ti_float.d src/rt/typeinfo/ti_idouble.d src/rt/typeinfo/ti_ifloat.d src/rt/typeinfo/ti_int.d src/rt/typeinfo/ti_ireal.d src/rt/typeinfo/ti_long.d src/rt/typeinfo/ti_n.d src/rt/typeinfo/ti_ptr.d src/rt/typeinfo/ti_real.d src/rt/typeinfo/ti_short.d src/rt/typeinfo/ti_ubyte.d src/rt/typeinfo/ti_ucent.d src/rt/typeinfo/ti_uint.d src/rt/typeinfo/ti_ulong.d src/rt/typeinfo/ti_ushort.d src/rt/typeinfo/ti_void.d src/rt/typeinfo/ti_wchar.d src/etc/linux/memoryerror.d generated/linux/release/64/errno_c.o generated/linux/release/64/threadasm.o
CC      libavfilter/vf_mergeplanes.o
CC      libavfilter/vf_mestimate.o
CC      libavfilter/vf_midequalizer.o
CC      libavfilter/vf_minterpolate.o
CC      libavfilter/vf_misc_vaapi.o
CC      libavfilter/vf_mix.o
CC      libavfilter/vf_mpdecimate.o
CC      libavfilter/vf_neighbor.o
CC      libavfilter/vf_nlmeans.o
/build/dmd/generated/linux/release/64/dmd -conf= -lib -ofgenerated/linux/release/64/libdruntime.so.a generated/linux/release/64/libdruntime.so.o generated/linux/release/64/errno_c.o generated/linux/release/64/threadasm.o
CC      libavfilter/vf_nnedi.o
cc -c -m64 -fPIC -DHAVE_UNISTD_H -O3 etc/c/zlib/adler32.c -ogenerated/linux/release/64/etc/c/zlib/adler32.o
cc -c -m64 -fPIC -DHAVE_UNISTD_H -O3 etc/c/zlib/compress.c -ogenerated/linux/release/64/etc/c/zlib/compress.o
cc -c -m64 -fPIC -DHAVE_UNISTD_H -O3 etc/c/zlib/crc32.c -ogenerated/linux/release/64/etc/c/zlib/crc32.o
cc -c -m64 -fPIC -DHAVE_UNISTD_H -O3 etc/c/zlib/deflate.c -ogenerated/linux/release/64/etc/c/zlib/deflate.o
cc -c -m64 -fPIC -DHAVE_UNISTD_H -O3 etc/c/zlib/gzclose.c -ogenerated/linux/release/64/etc/c/zlib/gzclose.o
cc -c -m64 -fPIC -DHAVE_UNISTD_H -O3 etc/c/zlib/gzlib.c -ogenerated/linux/release/64/etc/c/zlib/gzlib.o
cc -c -m64 -fPIC -DHAVE_UNISTD_H -O3 etc/c/zlib/gzread.c -ogenerated/linux/release/64/etc/c/zlib/gzread.o
cc -c -m64 -fPIC -DHAVE_UNISTD_H -O3 etc/c/zlib/gzwrite.c -ogenerated/linux/release/64/etc/c/zlib/gzwrite.o
cc -c -m64 -fPIC -DHAVE_UNISTD_H -O3 etc/c/zlib/infback.c -ogenerated/linux/release/64/etc/c/zlib/infback.o
cc -c -m64 -fPIC -DHAVE_UNISTD_H -O3 etc/c/zlib/inffast.c -ogenerated/linux/release/64/etc/c/zlib/inffast.o
cc -c -m64 -fPIC -DHAVE_UNISTD_H -O3 etc/c/zlib/inflate.c -ogenerated/linux/release/64/etc/c/zlib/inflate.o
cc -c -m64 -fPIC -DHAVE_UNISTD_H -O3 etc/c/zlib/inftrees.c -ogenerated/linux/release/64/etc/c/zlib/inftrees.o
CC      libavfilter/vf_noise.o
cc -c -m64 -fPIC -DHAVE_UNISTD_H -O3 etc/c/zlib/trees.c -ogenerated/linux/release/64/etc/c/zlib/trees.o
cc -c -m64 -fPIC -DHAVE_UNISTD_H -O3 etc/c/zlib/uncompr.c -ogenerated/linux/release/64/etc/c/zlib/uncompr.o
cc -c -m64 -fPIC -DHAVE_UNISTD_H -O3 etc/c/zlib/zutil.c -ogenerated/linux/release/64/etc/c/zlib/zutil.o
make -C ../druntime -f posix.mak MODEL=64 DMD=/build/dmd/generated/linux/release/64/dmd OS=linux BUILD=release
make[1]: Entering directory '/build/druntime'
CC      libavfilter/vf_normalize.o
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
make[1]: Nothing to be done for 'target'.
make[1]: Leaving directory '/build/druntime'
/build/dmd/generated/linux/release/64/dmd -version=TZDatabaseDir -version=LibcurlPath -J/build/phobos -conf= -I../druntime/import  -w -de -preview=dip1000 -m64 -fPIC -transition=complex -O -release -lib -ofgenerated/linux/release/64/libphobos2.a ../druntime/generated/linux/release/64/libdruntime.a std/array.d std/ascii.d std/base64.d std/bigint.d std/bitmanip.d std/compiler.d std/complex.d std/concurrency.d std/conv.d std/csv.d std/demangle.d std/encoding.d std/exception.d std/file.d std/format.d std/functional.d std/getopt.d std/json.d std/math.d std/mathspecial.d std/meta.d std/mmfile.d std/numeric.d std/outbuffer.d std/package.d std/parallelism.d std/path.d std/process.d std/random.d std/signals.d std/socket.d std/stdint.d std/stdio.d std/string.d std/system.d std/traits.d std/typecons.d std/uni.d std/uri.d std/utf.d std/uuid.d std/variant.d std/xml.d std/zip.d std/zlib.d std/algorithm/comparison.d std/algorithm/iteration.d std/algorithm/mutation.d std/algorithm/package.d std/algorithm/searching.d std/algorithm/setops.d std/algorithm/sorting.d std/container/array.d std/container/binaryheap.d std/container/dlist.d std/container/package.d std/container/rbtree.d std/container/slist.d std/container/util.d std/datetime/date.d std/datetime/interval.d std/datetime/package.d std/datetime/stopwatch.d std/datetime/systime.d std/datetime/timezone.d std/digest/crc.d std/digest/hmac.d std/digest/md.d std/digest/murmurhash.d std/digest/package.d std/digest/ripemd.d std/digest/sha.d std/experimental/allocator/common.d std/experimental/allocator/gc_allocator.d std/experimental/allocator/mallocator.d std/experimental/allocator/mmap_allocator.d std/experimental/allocator/package.d std/experimental/allocator/showcase.d std/experimental/allocator/typed.d std/experimental/allocator/building_blocks/affix_allocator.d std/experimental/allocator/building_blocks/aligned_block_list.d std/experimental/allocator/building_blocks/allocator_list.d std/experimental/allocator/building_blocks/ascending_page_allocator.d std/experimental/allocator/building_blocks/bucketizer.d std/experimental/allocator/building_blocks/fallback_allocator.d std/experimental/allocator/building_blocks/free_list.d std/experimental/allocator/building_blocks/free_tree.d std/experimental/allocator/building_blocks/bitmapped_block.d std/experimental/allocator/building_blocks/kernighan_ritchie.d std/experimental/allocator/building_blocks/null_allocator.d std/experimental/allocator/building_blocks/package.d std/experimental/allocator/building_blocks/quantizer.d std/experimental/allocator/building_blocks/region.d std/experimental/allocator/building_blocks/scoped_allocator.d std/experimental/allocator/building_blocks/segregator.d std/experimental/allocator/building_blocks/stats_collector.d std/experimental/logger/core.d std/experimental/logger/filelogger.d std/experimental/logger/nulllogger.d std/experimental/logger/multilogger.d std/experimental/logger/package.d std/net/curl.d std/net/isemail.d std/experimental/checkedint.d std/experimental/typecons.d std/range/interfaces.d std/range/package.d std/range/primitives.d std/regex/package.d std/regex/internal/generator.d std/regex/internal/ir.d std/regex/internal/parser.d std/regex/internal/backtracking.d std/regex/internal/tests.d std/regex/internal/tests2.d std/regex/internal/thompson.d std/regex/internal/kickstart.d std/windows/charset.d std/windows/registry.d std/windows/syserror.d etc/c/curl.d etc/c/odbc/sql.d etc/c/odbc/sqlext.d etc/c/odbc/sqltypes.d etc/c/odbc/sqlucode.d etc/c/sqlite3.d etc/c/zlib.d std/algorithm/internal.d std/digest/digest.d std/internal/cstring.d std/internal/digest/sha_SSSE3.d std/internal/math/biguintcore.d std/internal/math/biguintnoasm.d std/internal/math/biguintx86.d std/internal/math/errorfunction.d std/internal/math/gammafunction.d std/internal/scopebuffer.d std/internal/test/dummyrange.d std/internal/test/range.d std/internal/unicode_comp.d std/internal/unicode_decomp.d std/internal/unicode_grapheme.d std/internal/unicode_norm.d std/internal/unicode_tables.d std/internal/windows/advapi32.d std/typetuple.d generated/linux/release/64/etc/c/zlib/adler32.o generated/linux/release/64/etc/c/zlib/compress.o generated/linux/release/64/etc/c/zlib/crc32.o generated/linux/release/64/etc/c/zlib/deflate.o generated/linux/release/64/etc/c/zlib/gzclose.o generated/linux/release/64/etc/c/zlib/gzlib.o generated/linux/release/64/etc/c/zlib/gzread.o generated/linux/release/64/etc/c/zlib/gzwrite.o generated/linux/release/64/etc/c/zlib/infback.o generated/linux/release/64/etc/c/zlib/inffast.o generated/linux/release/64/etc/c/zlib/inflate.o generated/linux/release/64/etc/c/zlib/inftrees.o generated/linux/release/64/etc/c/zlib/trees.o generated/linux/release/64/etc/c/zlib/uncompr.o generated/linux/release/64/etc/c/zlib/zutil.o
/build/dmd/generated/linux/release/64/dmd -version=TZDatabaseDir -version=LibcurlPath -J/build/phobos -conf= -I../druntime/import  -w -de -preview=dip1000 -m64 -fPIC -transition=complex -O -release -shared -defaultlib= -debuglib= -L-lpthread -L-lm -ofgenerated/linux/release/64/libphobos2.so.0.91.1 -L-soname=libphobos2.so.0.91 ../druntime/generated/linux/release/64/libdruntime.so.a -L-ldl std/array.d std/ascii.d std/base64.d std/bigint.d std/bitmanip.d std/compiler.d std/complex.d std/concurrency.d std/conv.d std/csv.d std/demangle.d std/encoding.d std/exception.d std/file.d std/format.d std/functional.d std/getopt.d std/json.d std/math.d std/mathspecial.d std/meta.d std/mmfile.d std/numeric.d std/outbuffer.d std/package.d std/parallelism.d std/path.d std/process.d std/random.d std/signals.d std/socket.d std/stdint.d std/stdio.d std/string.d std/system.d std/traits.d std/typecons.d std/uni.d std/uri.d std/utf.d std/uuid.d std/variant.d std/xml.d std/zip.d std/zlib.d std/algorithm/comparison.d std/algorithm/iteration.d std/algorithm/mutation.d std/algorithm/package.d std/algorithm/searching.d std/algorithm/setops.d std/algorithm/sorting.d std/container/array.d std/container/binaryheap.d std/container/dlist.d std/container/package.d std/container/rbtree.d std/container/slist.d std/container/util.d std/datetime/date.d std/datetime/interval.d std/datetime/package.d std/datetime/stopwatch.d std/datetime/systime.d std/datetime/timezone.d std/digest/crc.d std/digest/hmac.d std/digest/md.d std/digest/murmurhash.d std/digest/package.d std/digest/ripemd.d std/digest/sha.d std/experimental/allocator/common.d std/experimental/allocator/gc_allocator.d std/experimental/allocator/mallocator.d std/experimental/allocator/mmap_allocator.d std/experimental/allocator/package.d std/experimental/allocator/showcase.d std/experimental/allocator/typed.d std/experimental/allocator/building_blocks/affix_allocator.d std/experimental/allocator/building_blocks/aligned_block_list.d std/experimental/allocator/building_blocks/allocator_list.d std/experimental/allocator/building_blocks/ascending_page_allocator.d std/experimental/allocator/building_blocks/bucketizer.d std/experimental/allocator/building_blocks/fallback_allocator.d std/experimental/allocator/building_blocks/free_list.d std/experimental/allocator/building_blocks/free_tree.d std/experimental/allocator/building_blocks/bitmapped_block.d std/experimental/allocator/building_blocks/kernighan_ritchie.d std/experimental/allocator/building_blocks/null_allocator.d std/experimental/allocator/building_blocks/package.d std/experimental/allocator/building_blocks/quantizer.d std/experimental/allocator/building_blocks/region.d std/experimental/allocator/building_blocks/scoped_allocator.d std/experimental/allocator/building_blocks/segregator.d std/experimental/allocator/building_blocks/stats_collector.d std/experimental/logger/core.d std/experimental/logger/filelogger.d std/experimental/logger/nulllogger.d std/experimental/logger/multilogger.d std/experimental/logger/package.d std/net/curl.d std/net/isemail.d std/experimental/checkedint.d std/experimental/typecons.d std/range/interfaces.d std/range/package.d std/range/primitives.d std/regex/package.d std/regex/internal/generator.d std/regex/internal/ir.d std/regex/internal/parser.d std/regex/internal/backtracking.d std/regex/internal/tests.d std/regex/internal/tests2.d std/regex/internal/thompson.d std/regex/internal/kickstart.d std/windows/charset.d std/windows/registry.d std/windows/syserror.d etc/c/curl.d etc/c/odbc/sql.d etc/c/odbc/sqlext.d etc/c/odbc/sqltypes.d etc/c/odbc/sqlucode.d etc/c/sqlite3.d etc/c/zlib.d std/algorithm/internal.d std/digest/digest.d std/internal/cstring.d std/internal/digest/sha_SSSE3.d std/internal/math/biguintcore.d std/internal/math/biguintnoasm.d std/internal/math/biguintx86.d std/internal/math/errorfunction.d std/internal/math/gammafunction.d std/internal/scopebuffer.d std/internal/test/dummyrange.d std/internal/test/range.d std/internal/unicode_comp.d std/internal/unicode_decomp.d std/internal/unicode_grapheme.d std/internal/unicode_norm.d std/internal/unicode_tables.d std/internal/windows/advapi32.d std/typetuple.d generated/linux/release/64/etc/c/zlib/adler32.o generated/linux/release/64/etc/c/zlib/compress.o generated/linux/release/64/etc/c/zlib/crc32.o generated/linux/release/64/etc/c/zlib/deflate.o generated/linux/release/64/etc/c/zlib/gzclose.o generated/linux/release/64/etc/c/zlib/gzlib.o generated/linux/release/64/etc/c/zlib/gzread.o generated/linux/release/64/etc/c/zlib/gzwrite.o generated/linux/release/64/etc/c/zlib/infback.o generated/linux/release/64/etc/c/zlib/inffast.o generated/linux/release/64/etc/c/zlib/inflate.o generated/linux/release/64/etc/c/zlib/inftrees.o generated/linux/release/64/etc/c/zlib/trees.o generated/linux/release/64/etc/c/zlib/uncompr.o generated/linux/release/64/etc/c/zlib/zutil.o
CC      libavfilter/vf_null.o
CC      libavfilter/vf_overlay.o
CC      libavfilter/vf_overlay_qsv.o
CC      libavfilter/vf_owdenoise.o
CC      libavfilter/vf_pad.o
CC      libavfilter/vf_palettegen.o
CC      libavfilter/vf_paletteuse.o
CC      libavfilter/vf_perspective.o
CC      libavfilter/vf_phase.o
CC      libavfilter/vf_photosensitivity.o
CC      libavfilter/vf_pixdesctest.o
CC      libavfilter/vf_pp.o
libavfilter/vf_pp.c: In function 'pp_filter_frame':
libavfilter/vf_pp.c:140:5: warning: 'av_frame_get_qp_table' is deprecated [-Wdeprecated-declarations]
  140 |     qp_table = av_frame_get_qp_table(inbuf, &qstride, &qp_type);
      |     ^~~~~~~~
In file included from libavfilter/avfilter.h:44,
                 from libavfilter/internal.h:28,
                 from libavfilter/vf_pp.c:29:
./libavutil/frame.h:725:9: note: declared here
  725 | int8_t *av_frame_get_qp_table(AVFrame *f, int *stride, int *type);
      |         ^~~~~~~~~~~~~~~~~~~~~
CC      libavfilter/vf_pp7.o
libavfilter/vf_pp7.c: In function 'filter_frame':
libavfilter/vf_pp7.c:328:9: warning: 'av_frame_get_qp_table' is deprecated [-Wdeprecated-declarations]
--
Running dshell tests
 ... dshell/cpp_header_gen.d
 ... fail_compilation/fail12485.sh
 ... compilable/99bottles.d         -fPIC ()
 ... compilable/Test16206.d         -fPIC ()
CC      libavfilter/vf_tinterlace.o
 ... compilable/a3682.d             -fPIC ()
 ... compilable/aggr_alignment.d    -fPIC ()
 ... compilable/aliasdecl.d         -fPIC ()
 ... compilable/alignment.d         -fPIC ()
 ... compilable/art4769.d           -fPIC ()
 ... fail_compilation/aacmp10381.d  -fPIC ()
 ... compilable/b11118.d            -fPIC ()
 ... fail_compilation/b15069.d      -fPIC ()
 ... compilable/b12001.d            -fPIC ()
CC      libavfilter/vf_tonemap.o
 ... compilable/b1215.d             -o- -fPIC ()
 ... fail_compilation/b15875.d      -fPIC ()
 ... fail_compilation/b16360.d      -inline -fPIC ()
 ... compilable/b15206.d            -O -fPIC ()
 ... fail_compilation/b17259.d      -fPIC ()
 ... fail_compilation/b17285.d      -fPIC ()
 ... compilable/b15428.d            -fPIC ()
 ... fail_compilation/b17918.d      -fPIC ()
impure path `/tmp/dmd_runWK6Z1t' used in link
collect2: error: ld returned 1 exit status
Error: linker exited with status 1
 ... compilable/b16244.d            -fPIC ()
 ... fail_compilation/b19523.d      -fPIC ()
 ... fail_compilation/b19685.d      -fPIC ()
CC      libavfilter/vf_tonemap_vaapi.o
 ... compilable/b16346.d            -fPIC ()
 ... fail_compilation/b19691.d      -de -fPIC ()
 ... fail_compilation/b19691e.d     -de -fPIC ()
 ... compilable/b16355.d            -c -fPIC ()
 ... compilable/b16382.d            -c -fPIC ()
 ... fail_compilation/b19717.d      -fPIC ()
 ... compilable/b16483.d            -fPIC ()
 ... fail_compilation/b19717a.d     -de -fPIC ()
 ... compilable/b16598.d            -fPIC ()
 ... fail_compilation/b19730.d      -fPIC ()
 ... dshell/depsprot.d
 ... compilable/b16697.d            -fPIC ()
 ... fail_compilation/b20011.d      -fPIC ()
 ... compilable/b16967.d            -c -fPIC ()
 ... fail_compilation/b3841.d       -w -o- -fPIC ()
CC      libavfilter/vf_tpad.o
 ... fail_compilation/b6227.d       -fPIC ()
 ... compilable/b16976.d            -m64 -fPIC ()
 ... fail_compilation/betterc.d     -betterC -fPIC ()
 ... compilable/b17111.d            -fPIC ()
 ... fail_compilation/bug15613.d    -fPIC ()
 ... fail_compilation/bug16165.d    -fPIC ()
 ... compilable/b17651.d            -c -D -Ddtest_results/compilable -fPIC ()
 ... fail_compilation/bug18743.d    -de -fPIC ()
 ... fail_compilation/bug19569.d    -fPIC ()
 ... fail_compilation/bug4283.d     -fPIC ()
 ... compilable/b18197.d            -c -m32 -O -inline -fPIC ()
 ... compilable/b18242.d            -c -fPIC ()
 ... fail_compilation/bug5.d        -fPIC ()
 ... fail_compilation/bug5b.d       -fPIC ()
CC      libavfilter/vf_transpose.o
 ... compilable/b18489.d            -O -m64 -fPIC ()
 ... fail_compilation/bug8150a.d    -fPIC ()
 ... fail_compilation/bug8150b.d    -fPIC ()
 ... compilable/b19002.d            -fPIC ()
 ... fail_compilation/bug8891.d     -fPIC ()
 ... compilable/b19432.d            -fPIC ()
 ... fail_compilation/bug9631.d     -fPIC ()
 ... compilable/b19442.d            -fPIC ()
 ... fail_compilation/ccast.d       -fPIC ()
 ... fail_compilation/cerrors.d     -wi -fPIC ()
 ... dshell/linker_flag_with_spaces.d
 ... compilable/b19775.d            -fPIC ()
 ... fail_compilation/checkimports2.d -fPIC ()
 ... fail_compilation/circ10280.d   -fPIC ()
 ... compilable/b19829.d            -fPIC ()
 ... fail_compilation/class1.d      -fPIC ()
 ... compilable/b20011.d            -fPIC ()
 ... fail_compilation/class2.d      -fPIC ()
 ... compilable/b20045.d            -fPIC ()
 ... fail_compilation/commaexp.d    -o- -fPIC ()
 ... compilable/b20067.d            -fPIC ()
 ... fail_compilation/constraints_aggr.d -fPIC ()
 ... compilable/b33.d               -fPIC ()
 ... fail_compilation/constraints_defs.d -fPIC ()
 ... fail_compilation/constraints_func1.d -fPIC ()
 ... compilable/b6227.d             -fPIC ()
 ... fail_compilation/constraints_func2.d -fPIC ()
CC      libavfilter/vf_transpose_vaapi.o
 ... fail_compilation/constraints_func3.d -fPIC ()
 ... compilable/b6395.d             -Icompilable/extra-files -fPIC ()
 ... fail_compilation/constraints_tmpl.d -fPIC ()
 ... compilable/b9490.d             -fPIC ()
 ... fail_compilation/cppeh1.d      -fPIC ()
 ... compilable/betterCarray.d      -betterC -fPIC ()
 ... fail_compilation/cppeh2.d      -fPIC ()
--
 ... fail_compilation/diag12829.d   -fPIC ()
 ... compilable/ddoc14383.d         -D -Ddtest_results/compilable -o- -fPIC ()
 ... fail_compilation/diag13028.d   -fPIC ()
 ... fail_compilation/diag13082.d   -fPIC ()
 ... fail_compilation/diag13109.d   -lib -run fail_compilation/diag13109.d -fPIC ()
 ... compilable/ddoc14413.d         -D -Ddtest_results/compilable -o- -fPIC ()
 ... fail_compilation/diag13142.d   -fPIC ()
 ... fail_compilation/diag13281.d   -fPIC ()
 ... fail_compilation/diag13320.d   -fPIC ()
 ... compilable/ddoc14633.d         -D -Ddtest_results/compilable -w -o- -fPIC ()
 ... fail_compilation/diag13333.d   -fPIC ()
 ... compilable/ddoc14778.d         -D -Ddtest_results/compilable -o- -fPIC ()
 ... fail_compilation/diag13528.d   -fPIC ()
 ... fail_compilation/diag13609a.d  -fPIC ()
 ... fail_compilation/diag13609b.d  -fPIC ()
 ... fail_compilation/diag13787.d   -o- -fPIC ()
 ... compilable/ddoc15475.d         -D -Ddtest_results/compilable -o- -fPIC ()
==============================
Test 'dshell/sameenv.d' failed. The logged output:
[COMPILE_TEST] '/build/dmd/generated/linux/release/64/dmd' '-conf=' '-m64' '-fPIC' '-odtest_results/dshell/sameenv' '-oftest_results/dshell/sameenv/run' '-I=/build/dmd/test/dshell' '-I=test_results/dshell/sameenv' '-I=/build/dmd/test/tools/dshell_prebuilt' '-i' '-i=-dshell_prebuilt' 'test_results/dshell_prebuilt.o' '/build/dmd/test/dshell/sameenv.d'
[RUN_TEST] 'test_results/dshell/sameenv/run'
[RUN] '/build/dmd/generated/linux/release/64/dmd' '-m64' '-oftest_results/dshell/sameenv/printenv' 'dshell/extra-files/printenv.d'
[RUN] 'test_results/dshell/sameenv/printenv' > test_results/dshell/sameenv/envFromExe.txt
[RUN] '/build/dmd/generated/linux/release/64/dmd' '-m64' '-run' 'dshell/extra-files/printenv.d' > test_results/dshell/sameenv/envFromRun.txt
impure path `/tmp/dmd_runXCl5BE' used in link
collect2: error: ld returned 1 exit status
Error: linker exited with status 1
core.exception.AssertError@tools/dshell_prebuilt/dshell_prebuilt.d(170): last command failed
----------------
??:? _d_assert_msg [0x7ffff7e02566]
??:? [0x460c3b]
??:? [0x460e41]
??:? [0x4ae0a7]
??:? void rt.dmain2._d_run_main2(char[][], ulong, extern (C) int function(char[][])*).runAll().__lambda1() [0x7ffff7e2d8e6]
??:? void rt.dmain2._d_run_main2(char[][], ulong, extern (C) int function(char[][])*).tryExec(scope void delegate()) [0x7ffff7e2d794]
??:? void rt.dmain2._d_run_main2(char[][], ulong, extern (C) int function(char[][])*).runAll() [0x7ffff7e2d86e]
??:? void rt.dmain2._d_run_main2(char[][], ulong, extern (C) int function(char[][])*).tryExec(scope void delegate()) [0x7ffff7e2d794]
??:? _d_run_main2 [0x7ffff7e2d6fc]
??:? _d_run_main [0x7ffff7e2d479]
??:? [0x4ae1eb]
??:? __libc_start_main [0x7ffff7497c7c]
Error: last command exited with code 1
==============================
make[1]: *** [Makefile:156: test_results/dshell/sameenv.d.out] Error 1
make: *** [Makefile:206: start_dshell_tests] Error 2
make: *** Waiting for unfinished jobs....
 ... fail_compilation/diag13884.d   -fPIC ()
 ... compilable/ddoc17697.d         -D -Ddtest_results/compilable -o- -fPIC ()
 ... fail_compilation/diag13942.d   -fPIC ()
 ... fail_compilation/diag14102.d   -fPIC ()
 ... compilable/ddoc18361.d         -D -Ddtest_results/compilable -o- -d -fPIC ()
 ... fail_compilation/diag14163.d   -fPIC ()
 ... fail_compilation/diag14235.d   -fPIC ()
 ... compilable/ddoc198.d           -D -Ddtest_results/compilable -o- -fPIC ()
 ... fail_compilation/diag14818.d   -fPIC ()
 ... fail_compilation/diag14875.d   -o- -fPIC ()
 ... compilable/ddoc19814.d         -D -Ddtest_results/compilable -o- -fPIC ()
 ... fail_compilation/diag14876.d   -fPIC ()
 ... fail_compilation/diag15001.d   -o- -fPIC ()
 ... compilable/ddoc2.d             -D -Ddtest_results/compilable -o- -fPIC ()
 ... fail_compilation/diag15186.d   -fPIC ()
 ... fail_compilation/diag15209.d   -fPIC ()
 ... compilable/ddoc2273.d          -D -Ddtest_results/compilable -o- -m32 -fPIC ()
 ... fail_compilation/diag15340.d   -fPIC ()
 ... fail_compilation/diag15411.d   -o- -fPIC ()
 ... compilable/ddoc3.d             -D -Ddtest_results/compilable -o- -fPIC ()
 ... fail_compilation/diag1566.d    -fPIC ()
 ... fail_compilation/diag15669.d   -fPIC ()
 ... compilable/ddoc4.d             -D -Ddtest_results/compilable -o- -fPIC ()
 ... fail_compilation/diag15713.d   -fPIC ()
--
CC      libavfilter/vsrc_gradients.o
 ... fail_compilation/fail20163.d   -de -fPIC ()
 ... compilable/protattr.d          -o- -fPIC ()
 ... fail_compilation/fail20164.d   -de -fPIC ()
 ... compilable/protection.d        -de -fPIC ()
 ... fail_compilation/fail202.d     -fPIC ()
 ... compilable/pull6815.d          -inline -Icompilable/extra-files -fPIC ()
 ... fail_compilation/fail203.d     -fPIC ()
 ... fail_compilation/fail20376.d   -fPIC ()
CC      libavfilter/vsrc_life.o
 ... fail_compilation/fail204.d     -fPIC ()
 ... compilable/rdeps7016.d         -deps=test_results/compilable/rdeps7016.deps -Icompilable/extra-files -fPIC ()
 ... fail_compilation/fail20448.d   -fPIC ()
 ... compilable/readmodify_structclass.d -fPIC ()
 ... fail_compilation/fail205.d     -fPIC ()
 ... compilable/riia_ctor.d         -fPIC ()
 ... fail_compilation/fail20538.d   -fPIC ()
 ... fail_compilation/fail20547.d   -fPIC ()
 ... compilable/rvalueref.d         -preview=rvaluerefparam -fPIC ()
 ... fail_compilation/fail20551.d   -fPIC ()
 ... compilable/scope.d             -preview=dip1000 -fPIC ()
 ... fail_compilation/fail206.d     -fPIC ()
 ... fail_compilation/fail207.d     -fPIC ()
 ... compilable/scopeinfer.d        -fPIC (-dip1000)
 ... fail_compilation/fail20730a.d  -o- -fPIC ()
 ... fail_compilation/fail20730b.d  -verrors=spec -o- -fPIC ()
 ... compilable/shared_destructor.d -fPIC ()
CC      libavfilter/vsrc_mandelbrot.o
 ... compilable/sharedopt.d         -O -fPIC ()
 ... fail_compilation/fail208.d     -fPIC ()
 ... fail_compilation/fail209.d     -fPIC ()
 ... compilable/staticforeach.d     -o- -fPIC ()
 ... fail_compilation/fail212.d     -fPIC ()
 ... compilable/sw_transition_complex.d -transition=complex -fPIC ()
 ... fail_compilation/fail213.d     -fPIC ()
 ... compilable/sw_transition_field.d -transition=field -fPIC ()
 ... compilable/sw_transition_tls.d -transition=tls -fPIC ()
 ... fail_compilation/fail215.d     -fPIC ()
 ... fail_compilation/fail216.d     -fPIC ()
 ... compilable/test1.d             -fPIC ()
 ... fail_compilation/fail217.d     -fPIC ()
 ... compilable/test10056.d         -fPIC ()
 ... fail_compilation/fail218.d     -fPIC ()
 ... fail_compilation/fail2195.d    -de -fPIC ()
 ... fail_compilation/fail22.d      -fPIC ()
 ... compilable/test10066.d         -fPIC ()
 ... fail_compilation/fail220.d     -fPIC ()
CC      libavfilter/vsrc_mptestsrc.o
 ... fail_compilation/fail221.d     -fPIC ()
 ... compilable/test10073.d         -fPIC ()
 ... fail_compilation/fail222.d     -fPIC ()
--
 ... compilable/test314.d           -de -fPIC ()
 ... fail_compilation/fail_arrayop3b.d -o- -fPIC ()
 ... compilable/test324.d           -fPIC ()
 ... fail_compilation/fail_arrayop3c.d -o- -fPIC ()
 ... compilable/test3673.d          -fPIC ()
 ... fail_compilation/fail_casting.d -o- -fPIC ()
 ... fail_compilation/fail_casting1.d -fPIC ()
 ... compilable/test3775.d          -fPIC ()
STRIP   libavfilter/x86/yadif-16.o
skipping strip -x libavfilter/x86/yadif-16.o
CC      libavfilter/yadif_common.o
 ... fail_compilation/fail_casting2.d -o- -fPIC ()
 ... compilable/test4003.d          -fPIC ()
 ... fail_compilation/fail_circular.d -fPIC ()
 ... compilable/test4090.d          -fPIC ()
 ... fail_compilation/fail_circular2.d -fPIC ()
 ... fail_compilation/fail_contracts1.d -fPIC ()
 ... fail_compilation/fail_contracts2.d -fPIC ()
 ... compilable/test4364.d          -fPIC ()
 ... fail_compilation/fail_contracts3.d -fPIC ()
 ... fail_compilation/fail_contracts4.d -fPIC ()
 ... compilable/test4375.d          -unittest -fPIC ()
 ... fail_compilation/fail_isZeroInit.d -fPIC ()
 ... compilable/test50.d            -fPIC ()
 ... fail_compilation/fail_opover.d -o- -fPIC ()
 ... fail_compilation/fail_pretty_errors.d -verrors=context -fPIC ()
 ... compilable/test5227.d          -fPIC ()
CC      libswscale/alphablend.o
 ... fail_compilation/fail_scope.d  -preview=dip25 -fPIC ()
 ... fail_compilation/failattr.d    -o- -fPIC ()
 ... compilable/test55.d            -d -fPIC (-dw)
 ... fail_compilation/failcontracts.d -fPIC ()
 ... fail_compilation/faildeleteaa.d -fPIC ()
 ... compilable/test59.d            -fPIC ()
 ... fail_compilation/faildottypeinfo.d -fPIC ()
 ... compilable/test5973.d          -fPIC ()
 ... fail_compilation/failescape.d  -fPIC ()
 ... fail_compilation/failinout1.d  -fPIC ()
 ... compilable/test6013.d          -de -fPIC ()
 ... compilable/test602.d           -o- -fPIC ()
 ... fail_compilation/failinout2.d  -fPIC ()
 ... fail_compilation/failinout3748a.d -fPIC ()
 ... compilable/test6056a.d         -fPIC ()
 ... fail_compilation/failinout3748b.d -fPIC ()
 ... compilable/test6056b.d         -fPIC ()
 ... fail_compilation/failoffset.d  -fPIC ()
 ... compilable/test6056c.d         -fPIC ()
 ... fail_compilation/failsafea.d   -fPIC ()
 ... compilable/test6089.d          -fPIC ()
 ... fail_compilation/failsafeb.d   -fPIC ()
CC      libswscale/gamma.o
--
 ... fail_compilation/ice9291.d     -fPIC ()
 ... compilable/testimport12242.d   -fPIC ()
 ... fail_compilation/ice9338.d     -fPIC ()
 ... compilable/testlambdacomp.d    -fPIC ()
 ... fail_compilation/ice9406.d     -fPIC ()
 ... compilable/testlibmain.d       -lib -fPIC ()
 ... fail_compilation/ice9439.d     -fPIC ()
 ... compilable/testparse.d         -o- -fPIC ()
 ... compilable/testpostblit.d      -fPIC ()
 ... fail_compilation/ice9494.d     -fPIC ()
 ... fail_compilation/ice9540.d     -fPIC ()
 ... compilable/testprofile.d       -profile -fPIC ()
 ... fail_compilation/ice9545.d     -o- -fPIC ()
 ... compilable/testtempl2.d        -fPIC ()
 ... fail_compilation/ice9759.d     -fPIC ()
 ... compilable/traits.d            -extern-std=c++98 -fPIC ()
 ... compilable/uda.d               -fPIC ()
 ... fail_compilation/ice9806.d     -fPIC ()
 ... compilable/udamodule1.d        -fPIC ()
 ... fail_compilation/ice9865.d     -fPIC ()
 ... compilable/udamodule2.d        -fPIC ()
 ... fail_compilation/impconv.d     -fPIC ()!!! [DISABLED on linux]
 ... fail_compilation/imphint.d     -fPIC ()
 ... compilable/vcg-ast.d           -vcg-ast -o- -fPIC ()
 ... fail_compilation/isreturnonstack.d -fPIC ()
 ... compilable/verrors_spec.d      -verrors=spec -fPIC ()
 ... fail_compilation/issue16020.d  -fPIC ()
 ... fail_compilation/issue3827.d   -de -fPIC ()
 ... compilable/version.d           -fPIC ()
 ... compilable/vgc1.d              -vgc -o- -fPIC ()
 ... fail_compilation/json.d        -Xi -fPIC ()
 ... fail_compilation/json2.d       -Xi= -fPIC ()
 ... compilable/vgc2.d              -vgc -o- -fPIC ()
 ... fail_compilation/json3.d       -Xifoo -fPIC ()
 ... fail_compilation/jsonBadField1.d -Xi=UNKNOWN_FIELD_NAME -fPIC ()
 ... fail_compilation/jsonBadField2.d -Xi=,! -fPIC ()
 ... compilable/vgc3.d              -vgc -o- -fPIC ()
 ... fail_compilation/lexer1.d      -fPIC ()
 ... fail_compilation/lexer2.d      -fPIC ()
 ... fail_compilation/lexer3.d      -fPIC ()
 ... fail_compilation/lexer4.d      -fPIC ()
 ... fail_compilation/lexer5.d      -fPIC ()
 ... fail_compilation/lookup.d      -fPIC ()
 ... fail_compilation/mangle1.d     -fPIC ()
 ... fail_compilation/mangle2.d     -fPIC ()
 ... compilable/warn3882.d          -fPIC (-w -wi -debug)
 ... fail_compilation/misc_parser_err_cov1.d -verrors=0 -fPIC ()
 ... compilable/ddoc9764.sh
 ... fail_compilation/mixin.d       -mixin=test_results/fail_compilation/mixin_test.mixin -fPIC ()
 ... fail_compilation/mixin_gc.d    -mixin=test_results/fail_compilation/mixin_test.mixin -lowmem -fPIC ()
 ... fail_compilation/mixintype2.d  -fPIC ()
 ... compilable/dmdcliflags.sh
 ... fail_compilation/moduleundefuda.d -fPIC ()
 ... fail_compilation/needspkgmod.d -Icompilable -fPIC ()
 ... fail_compilation/nestedtempl0.d -fPIC ()
 ... fail_compilation/nestedtempl1.d -fPIC ()
 ... compilable/issue15574.sh
 ... fail_compilation/nestedtempl2.d -fPIC ()
 ... fail_compilation/nestedtempl3.d -fPIC ()
 ... fail_compilation/no_Throwable.d -c -fPIC ()
 ... fail_compilation/no_TypeInfo.d -c -fPIC ()
 ... fail_compilation/no_object.d   -fPIC ()
 ... fail_compilation/nogc1.d       -o- -fPIC ()
 ... fail_compilation/nogc2.d       -o- -fPIC ()
 ... fail_compilation/nogc3.d       -o- -fPIC ()
 ... fail_compilation/nosharedaccess.d -preview=nosharedaccess -fPIC ()
 ... fail_compilation/notype.d      -fPIC ()
 ... fail_compilation/parse12924.d  -fPIC ()
 ... fail_compilation/parse12967a.d -fPIC ()
 ... fail_compilation/parse12967b.d -fPIC ()
 ... fail_compilation/parse13361.d  -fPIC ()
 ... fail_compilation/parse14285.d  -fPIC ()
 ... compilable/issue17167.sh
 ... fail_compilation/parse14745.d  -fPIC ()
 ... fail_compilation/parseStc.d    -fPIC ()
 ... fail_compilation/parseStc2.d   -fPIC ()
 ... compilable/issue19243.sh
 ... fail_compilation/parseStc3.d   -fPIC ()
 ... fail_compilation/parseStc4.d   -fPIC ()
 ... fail_compilation/parseStc5.d   -fPIC ()
 ... fail_compilation/pragmainline.d -fPIC ()
 ... fail_compilation/pragmainline2.d -inline -fPIC ()
 ... fail_compilation/pragmas.d     -fPIC ()
 ... fail_compilation/protattr1.d   -fPIC ()
 ... fail_compilation/protattr2.d   -fPIC ()
 ... fail_compilation/protattr3.d   -fPIC ()
 ... fail_compilation/reserved_version.d -verrors=0 -fPIC ()
 ... fail_compilation/reserved_version_switch.d -verrors=0 -version=DigitalMars -version=GNU -version=LDC -version=SDC -version=Windows -version=Win32 -version=Win64 -version=linux -version=OSX -version=FreeBSD -version=OpenBSD -version=NetBSD -version=DragonFlyBSD -version=BSD -version=Solaris -version=Posix -version=AIX -version=Haiku -version=SkyOS -version=SysV3 -version=SysV4 -version=Hurd -version=Android -version=Cygwin -version=MinGW -version=FreeStanding -version=X86 -version=X86_64 -version=ARM -version=ARM_Thumb -version=ARM_SoftFloat -version=ARM_SoftFP -version=ARM_HardFloat -version=AArch64 -version=Epiphany -version=PPC -version=PPC_SoftFloat -version=PPC_HardFloat -version=PPC64 -version=IA64 -version=MIPS32 -version=MIPS64 -version=MIPS_O32 -version=MIPS_N32 -version=MIPS_O64 -version=MIPS_N64 -version=MIPS_EABI -version=MIPS_SoftFloat -version=MIPS_HardFloat -version=NVPTX -version=NVPTX64 -version=RISCV32 -version=RISCV64 -version=SPARC -version=SPARC_V8Plus -version=SPARC_SoftFloat -version=SPARC_HardFloat -version=SPARC64 -version=S390 -version=S390X -version=SystemZ -version=HPPA -version=HPPA64 -version=SH -version=WebAssembly -version=WASI -version=Alpha -version=Alpha_SoftFloat -version=Alpha_HardFloat -version=LittleEndian -version=BigEndian -version=ELFv1 -version=ELFv2 -version=CRuntime_Bionic -version=CRuntime_DigitalMars -version=CRuntime_Glibc -version=CRuntime_Microsoft -version=CRuntime_Musl -version=CRuntime_UClibc -version=CRuntime_WASI -version=CppRuntime_Clang -version=CppRuntime_DigitalMars -version=CppRuntime_Gcc -version=CppRuntime_Microsoft -version=CppRuntime_Sun -version=D_Coverage -version=D_Ddoc -version=D_InlineAsm_X86 -version=D_InlineAsm_X86_64 -version=D_LP64 -version=D_X32 -version=D_HardFloat -version=D_SoftFloat -version=D_PIC -version=D_SIMD -version=D_Version2 -version=D_NoBoundsChecks -version=unittest -version=assert -version=all -version=none -debug=DigitalMars -debug=GNU -debug=LDC -debug=SDC -debug=Windows -debug=Win32 -debug=Win64 -debug=linux -debug=OSX -debug=FreeBSD -debug=OpenBSD -debug=NetBSD -debug=DragonFlyBSD -debug=BSD -debug=Solaris -debug=Posix -debug=AIX -debug=Haiku -debug=SkyOS -debug=SysV3 -debug=SysV4 -debug=Hurd -debug=Android -debug=Cygwin -debug=MinGW -debug=FreeStanding -debug=X86 -debug=X86_64 -debug=ARM -debug=ARM_Thumb -debug=ARM_SoftFloat -debug=ARM_SoftFP -debug=ARM_HardFloat -debug=AArch64 -debug=Epiphany -debug=PPC -debug=PPC_SoftFloat -debug=PPC_HardFloat -debug=PPC64 -debug=IA64 -debug=MIPS32 -debug=MIPS64 -debug=MIPS_O32 -debug=MIPS_N32 -debug=MIPS_O64 -debug=MIPS_N64 -debug=MIPS_EABI -debug=MIPS_SoftFloat -debug=MIPS_HardFloat -debug=NVPTX -debug=NVPTX64 -debug=SPARC -debug=SPARC_V8Plus -debug=SPARC_SoftFloat -debug=SPARC_HardFloat -debug=SPARC64 -debug=S390 -debug=S390X -debug=SystemZ -debug=HPPA -debug=HPPA64 -debug=SH -debug=WebAssembly -debug=WASI -debug=Alpha -debug=Alpha_SoftFloat -debug=Alpha_HardFloat -debug=LittleEndian -debug=BigEndian -debug=ELFv1 -debug=ELFv2 -debug=CRuntime_Bionic -debug=CRuntime_DigitalMars -debug=CRuntime_Glibc -debug=CRuntime_Microsoft -debug=CRuntime_Musl -debug=CRuntime_UClibc -debug=CRuntime_WASI -debug=CppRuntime_Clang -debug=CppRuntime_DigitalMars -debug=CppRuntime_Gcc -debug=CppRuntime_Microsoft -debug=CppRuntime_Sun -debug=D_Coverage -debug=D_Ddoc -debug=D_InlineAsm_X86 -debug=D_InlineAsm_X86_64 -debug=D_LP64 -debug=D_X32 -debug=D_HardFloat -debug=D_SoftFloat -debug=D_PIC -debug=D_SIMD -debug=D_Version2 -debug=D_NoBoundsChecks -debug=unittest -debug=assert -debug=all -debug=none -fPIC ()
 ... fail_compilation/retref2.d     -preview=dip25 -fPIC ()
 ... fail_compilation/retscope.d    -preview=dip1000 -fPIC ()
 ... fail_compilation/retscope2.d   -preview=dip1000 -fPIC ()
 ... fail_compilation/retscope3.d   -preview=dip1000 -fPIC ()
 ... fail_compilation/retscope4.d   -de -fPIC ()
 ... fail_compilation/retscope5.d   -preview=dip1000 -fPIC ()
 ... fail_compilation/retscope6.d   -preview=dip1000 -fPIC ()
 ... fail_compilation/scope_class.d -fPIC ()
 ... fail_compilation/scope_type.d  -de -fPIC ()
 ... fail_compilation/skip.d        -de -fPIC ()
==============================
Test compilable/issue19243.sh failed. The logged output:
impure path `/tmp/dmd_runht1Avb' used in link
collect2: error: ld returned 1 exit status
Error: linker exited with status 1
==============================
Test compilable/issue19243.sh failed. The xtrace output:
+ source compilable/issue19243.sh
++ [[ linux = *\w\i\n* ]]
++ [[ linux = *\f\r\e\e\b\s\d* ]]
++ '[' 1 == 0 ']'
++ TEST_DIR=test_results/compilable/issue19243
++ ORIG_D=test_results/compilable/issue19243/orig.d
++ ORIG_SO=test_results/compilable/issue19243/liborig.so
++ OVERRIDE_D=test_results/compilable/issue19243/override.d
++ OVERRIDE_SO=test_results/compilable/issue19243/liboverride.so
++ APP_D=test_results/compilable/issue19243/app.d
++ mkdir -p test_results/compilable/issue19243
++ /build/dmd/generated/linux/release/64/dmd -m64 -fPIC -shared -oftest_results/compilable/issue19243/liborig.so -
++ cat
++ cat
++ /build/dmd/generated/linux/release/64/dmd -m64 -fPIC -shared -oftest_results/compilable/issue19243/liboverride.so -
++ LD_LIBRARY_PATH=test_results/compilable/issue19243
++ /build/dmd/generated/linux/release/64/dmd -m64 -L-Ltest_results/compilable/issue19243 -Ltest_results/compilable/issue19243/liboverride.so -run -
++ cat
+ finish 1
+ set +x
 ... fail_compilation/spell9644.d   -o- -fPIC ()
make[1]: *** [Makefile:156: test_results/compilable/issue19243.sh.out] Error 1
make: *** [Makefile:194: start_compilable_tests] Error 2
 ... fail_compilation/staticarrayoverflow.d -m64 -fPIC ()
 ... fail_compilation/staticforeach1.d -fPIC ()
 ... fail_compilation/staticforeach2.d -fPIC ()
 ... fail_compilation/staticforeach3.d -fPIC ()
 ... fail_compilation/switches.d    -fPIC ()
 ... fail_compilation/t1252.d       -fPIC ()
 ... fail_compilation/test1.d       -fPIC ()
 ... fail_compilation/test10.d      -fPIC ()
 ... fail_compilation/test1021.d    -preview=dip1021 -fPIC ()
 ... fail_compilation/test11047.d   -fPIC ()
 ... fail_compilation/test11006.d   -main -de -fPIC ()
 ... fail_compilation/test11176.d   -fPIC ()
 ... fail_compilation/test12385.d   -fPIC ()
 ... fail_compilation/test12228.d   -fPIC ()
CC      libswscale/rgb2rgb.o
 ... fail_compilation/test12430.d   -m64 -fPIC ()
 ... fail_compilation/test12558.d   -fPIC ()
 ... fail_compilation/test12979.d   -fPIC ()
 ... fail_compilation/test12822.d   -fPIC ()
 ... fail_compilation/test13152.d   -fPIC ()
 ... fail_compilation/test13536.d   -fPIC ()
 ... fail_compilation/test13537.d   -fPIC ()
 ... fail_compilation/test13698.d   -m64 -fPIC ()
 ... fail_compilation/test13786.d   -fPIC ()
 ... fail_compilation/test14238.d   -preview=dip1000 -fPIC ()
--
 ... fail_compilation/test15704.d   -fPIC ()
 ... fail_compilation/test15785.d   -fPIC ()
 ... fail_compilation/test15785b.d  -fPIC ()
 ... fail_compilation/test15897.d   -de -fPIC ()
 ... fail_compilation/test15925.d   -fPIC ()
 ... fail_compilation/test15989.d   -fPIC ()
 ... fail_compilation/test16095.d   -fPIC ()
 ... fail_compilation/test16116.d   -m64 -fPIC ()
 ... fail_compilation/test16188.d   -fPIC ()
CC      libswscale/slice.o
 ... fail_compilation/test16193.d   -preview=dip1000 -fPIC ()
 ... fail_compilation/test16195.d   -fPIC ()
 ... fail_compilation/test16228.d   -preview=dip25 -fPIC ()
 ... fail_compilation/test16284.d   -preview=fieldwise -fPIC ()
 ... fail_compilation/test16365.d   -fPIC ()
 ... fail_compilation/test16381.d   -m64 -fPIC ()
 ... fail_compilation/test16523.d   -de -fPIC ()
 ... fail_compilation/test16589.d   -preview=dip1000 -fPIC ()
 ... fail_compilation/test16694.d   -fPIC ()
 ... fail_compilation/test17096.d   -fPIC ()
 ... fail_compilation/test17284.d   -fPIC ()
CC      libswscale/swscale.o
 ... fail_compilation/test17307.d   -fPIC ()
 ... fail_compilation/test17380.d   -fPIC ()
 ... runnable/xtest46.d             -preview=rvaluerefparam -fPIC (-inline -release -g -O)
 ... fail_compilation/test17380spec.d -verrors=spec -fPIC ()
 ... fail_compilation/test17422.d   -preview=dip1000 -fPIC ()
 ... fail_compilation/test17423.d   -preview=dip1000 -fPIC ()
 ... fail_compilation/test17425.d   -fPIC ()
 ... fail_compilation/test17450.d   -preview=dip1000 -preview=dip25 -fPIC ()
 ... fail_compilation/test17451.d   -fPIC ()
 ... fail_compilation/test17586.d   -o- -de -fPIC ()
 ... fail_compilation/test17868.d   -fPIC ()
 ... fail_compilation/test17868b.d  -fPIC ()
 ... fail_compilation/test17892.d   -preview=dip1000 -fPIC ()
CC      libswscale/swscale_unscaled.o
 ... fail_compilation/test17908a.d  -fPIC ()
 ... fail_compilation/test17908b.d  -fPIC ()
 ... fail_compilation/test17959.d   -preview=dip1000 -fPIC ()
 ... fail_compilation/test18130.d   -fPIC ()
 ... fail_compilation/test18282.d   -preview=dip1000 -fPIC ()
 ... fail_compilation/test18312.d   -betterC -fPIC ()
 ... fail_compilation/test18480.d   -i -fPIC ()
 ... fail_compilation/test18484.d   -preview=dip1000 -fPIC ()
 ... fail_compilation/test18554.d   -preview=dip1000 -fPIC ()
 ... fail_compilation/test18597.d   -fPIC ()
 ... fail_compilation/test18607.d   -fPIC ()
 ... fail_compilation/test18644.d   -preview=dip1000 -fPIC ()
 ... fail_compilation/test18708.d   -fPIC ()
 ... fail_compilation/test18736.d   -fPIC ()
 ... fail_compilation/test19097.d   -dip1000 -fPIC ()
 ... fail_compilation/test19107.d   -fPIC ()
 ... fail_compilation/test19112.d   -fPIC ()
 ... fail_compilation/test19176.d   -unittest -fPIC ()
 ... fail_compilation/test19193.d   -de -fPIC ()
 ... fail_compilation/test19473.d   -fPIC ()
 ... fail_compilation/test19608.d   -fPIC ()
 ... fail_compilation/test19646.d   -fPIC ()
 ... fail_compilation/test19661.d   -fPIC ()
 ... fail_compilation/test19971.d   -fPIC ()
 ... fail_compilation/test20096.d   -fPIC ()
 ... fail_compilation/test20149.d   -preview=dip1000 -fPIC ()
 ... fail_compilation/test20267.d   -fPIC ()
 ... fail_compilation/test20383.d   -fPIC ()
 ... fail_compilation/test20515.d   -verror-style=gnu -fPIC ()
 ... fail_compilation/test20549.d   -fPIC ()
 ... fail_compilation/test20569.d   -preview=dip1000 -fPIC ()
 ... fail_compilation/test20610.d   -fPIC ()
 ... fail_compilation/test314.d     -fPIC ()
 ... fail_compilation/test4682.d    -fPIC ()
 ... fail_compilation/test4682a.d   -fPIC ()
 ... fail_compilation/test4838.d    -fPIC ()
 ... fail_compilation/test4946.d    -fPIC ()
 ... fail_compilation/test5412a.d   -fPIC ()
 ... fail_compilation/test5412b.d   -fPIC ()
 ... fail_compilation/test5412c.d   -fPIC ()
 ... fail_compilation/test64.d      -fPIC ()
 ... fail_compilation/test6883.d    -fPIC ()
 ... fail_compilation/test8509.d    -fPIC ()
 ... fail_compilation/test8556.d    -fPIC ()
 ... fail_compilation/test8751.d    -fPIC ()
 ... fail_compilation/test9150.d    -fPIC ()
 ... fail_compilation/test9176.d    -fPIC ()
 ... fail_compilation/test9701.d    -fPIC ()
 ... fail_compilation/test9701b.d   -de -fPIC ()
 ... fail_compilation/testCols.d    -vcolumns -fPIC ()
 ... fail_compilation/testInference.d -fPIC ()
 ... fail_compilation/testpull1810.d -c -w -fPIC ()
 ... fail_compilation/testscopestatic.d -fPIC ()
 ... fail_compilation/trait_loc_err.d -fPIC ()
 ... fail_compilation/trait_loc_ov_err.d -fPIC ()
 ... fail_compilation/traits.d      -fPIC ()
 ... fail_compilation/traits_alone.d -fPIC ()
 ... fail_compilation/typeerrors.d  -fPIC ()
 ... fail_compilation/udaparams.d   -fPIC ()
 ... fail_compilation/vector_types.d -o- -fPIC ()
 ... fail_compilation/verifyhookexist.d -checkaction=context -fPIC ()
 ... fail_compilation/verrors0.d    -verrors=0 -fPIC ()
 ... fail_compilation/verrors5.d    -verrors=5 -fPIC ()
 ... fail_compilation/warn12809.d   -o- -w -fPIC ()
 ... fail_compilation/warn13679.d   -w -fPIC ()
 ... fail_compilation/warn7444.d    -w -fPIC ()
 ... fail_compilation/widechars.d   -fPIC ()
 ... fail_compilation/fail6592.sh
 ... fail_compilation/fail7524a.sh
 ... fail_compilation/testhtml.html -fPIC (-d -dw)
 ... fail_compilation/testhtml2.html -fPIC (-d -dw)
 ... fail_compilation/testhtml3.html -fPIC (-d -dw)
CC      libswscale/utils.o
CC      libswscale/vscale.o
CC      libswscale/x86/hscale_fast_bilinear_simd.o
X86ASM  libswscale/x86/input.o
STRIP   libswscale/x86/input.o
skipping strip -x libswscale/x86/input.o
X86ASM  libswscale/x86/output.o
STRIP   libswscale/x86/output.o
skipping strip -x libswscale/x86/output.o
CC      libswscale/x86/rgb2rgb.o
X86ASM  libswscale/x86/rgb_2_rgb.o
STRIP   libswscale/x86/rgb_2_rgb.o
skipping strip -x libswscale/x86/rgb_2_rgb.o
X86ASM  libswscale/x86/scale.o
STRIP   libswscale/x86/scale.o
skipping strip -x libswscale/x86/scale.o
--
CC      libavutil/audio_fifo.o
CC      libavutil/avsscanf.o
CC      libavutil/avstring.o
CC      libavutil/base64.o
CC      libavutil/blowfish.o
CC      libavutil/bprint.o
CC      libavutil/buffer.o
CC      libavutil/camellia.o
CC      libavutil/cast5.o
CC      libavutil/channel_layout.o
CC      libavutil/color_utils.o
CC      libavutil/cpu.o
In file included from libavutil/cpu.c:44:
/nix/store/bgvxpx97q789xc8rrginprlvk8p03p93-glibc-2.31-dev/include/sys/sysctl.h:21:2: warning: #warning "The <sys/sysctl.h> header is deprecated and will be removed." [-Wcpp]
   21 | #warning "The <sys/sysctl.h> header is deprecated and will be removed."
      |  ^~~~~~~
CC      libavutil/crc.o
CC      libavutil/des.o
CC      libavutil/dict.o
CC      libavutil/display.o
CC      libavutil/dovi_meta.o
 ... runnable/hospital.d            -fPIC (-inline -release -g -O)
CC      libavutil/downmix_info.o
CC      libavutil/encryption_info.o
 ... runnable/test34.d              -fPIC (-inline -release -g -O)
CC      libavutil/error.o
CC      libavutil/eval.o
 ... runnable/testsignals.d         -fPIC (-inline -release -g -O)
CC      libavutil/fifo.o
CC      libavutil/file.o
CC      libavutil/file_open.o
CC      libavutil/fixed_dsp.o
CC      libavutil/float_dsp.o
CC      libavutil/frame.o
CC      libavutil/hash.o
CC      libavutil/hdr_dynamic_metadata.o
CC      libavutil/hmac.o
CC      libavutil/hwcontext.o
CC      libavutil/hwcontext_cuda.o
 ... runnable/test23.d              -fPIC (-inline -release -g -O)
CC      libavutil/hwcontext_drm.o
CC      libavutil/hwcontext_qsv.o
CC      libavutil/hwcontext_vaapi.o
CC      libavutil/hwcontext_vdpau.o
CC      libavutil/imgutils.o
CC      libavutil/integer.o
CC      libavutil/intmath.o
CC      libavutil/lfg.o
CC      libavutil/lls.o
CC      libavutil/log.o
CC      libavutil/log2_tab.o
--
CC      libavcodec/eacmv.o
CC      libavcodec/eaidct.o
CC      libavcodec/eamad.o
CC      libavcodec/eatgq.o
CC      libavcodec/eatgv.o
 ... runnable/test30.d              -fPIC (-inline -release -g -O)
CC      libavcodec/eatqi.o
 ... runnable/test31.d              -fPIC ()
CC      libavcodec/elbg.o
 ... runnable/test32.d              -fPIC ()
CC      libavcodec/elsdec.o
CC      libavcodec/encode.o
libavcodec/encode.c: In function 'do_encode':
libavcodec/encode.c:370:9: warning: 'avcodec_encode_video2' is deprecated [-Wdeprecated-declarations]
  370 |         ret = avcodec_encode_video2(avctx, avctx->internal->buffer_pkt,
      |         ^~~
libavcodec/encode.c:259:25: note: declared here
  259 | int attribute_align_arg avcodec_encode_video2(AVCodecContext *avctx,
      |                         ^~~~~~~~~~~~~~~~~~~~~
libavcodec/encode.c:373:9: warning: 'avcodec_encode_audio2' is deprecated [-Wdeprecated-declarations]
  373 |         ret = avcodec_encode_audio2(avctx, avctx->internal->buffer_pkt,
      |         ^~~
libavcodec/encode.c:113:25: note: declared here
  113 | int attribute_align_arg avcodec_encode_audio2(AVCodecContext *avctx,
      |                         ^~~~~~~~~~~~~~~~~~~~~
CC      libavcodec/error_resilience.o
CC      libavcodec/escape124.o
CC      libavcodec/escape130.o
CC      libavcodec/evrcdec.o
CC      libavcodec/exif.o
 ... runnable/test3.d               -fPIC (-unittest -O -release -inline -g)
 ... runnable/test3449.d            -fPIC (-inline -release -g -O)
CC      libavcodec/exr.o
CC      libavcodec/exrdsp.o
CC      libavcodec/extract_extradata_bsf.o
CC      libavcodec/faandct.o
CC      libavcodec/faanidct.o
CC      libavcodec/faxcompr.o
CC      libavcodec/fdctdsp.o
CC      libavcodec/fft_fixed.o
CC      libavcodec/fft_fixed_32.o
CC      libavcodec/fft_float.o
 ... runnable/test3574a.d           -fPIC (-inline -release -g -O)
 ... runnable/test3574b.d           -fPIC (-inline -release -g -O)
CC      libavcodec/fft_init_table.o
CC      libavcodec/ffv1.o
CC      libavcodec/ffv1dec.o
 ... runnable/test3574c.d           -fPIC (-inline -release -g -O)
 ... runnable/test3574d.d           -fPIC (-inline -release -g -O)
CC      libavcodec/ffv1enc.o
 ... runnable/test37.d              -Jrunnable/extra-files -fPIC ()
--
CC      libavcodec/hevcdsp.o
 ... runnable/xtestenum.d           -fPIC ()
 ... runnable/cdvecfill.sh
 ... runnable/variadic.d            -fPIC (-inline -release -g -O)
 ... runnable/gdb15729.sh
 ... runnable/link14198a.sh
 ... runnable/xtest55.d             -fPIC ()
 ... runnable/link14198b.sh
 ... runnable/link14834.sh
 ... runnable/link846.sh
 ... runnable/linkdebug.sh
 ... runnable/mixin.sh
 ... runnable/paranoia.sh
 ... runnable/test10386.sh
 ... runnable/test10567.sh
 ... runnable/test13666.sh
 ... runnable/test13742.sh
 ... runnable/test13774.sh
 ... runnable/test16096.sh
 ... runnable/test17619.sh
 ... runnable/test17968.sh
 ... runnable/test18076.sh
==============================
Test runnable/test18076.sh failed. The logged output:
impure path `/tmp/dmd_runLx5w0q' used in link
collect2: error: ld returned 1 exit status
Error: linker exited with status 1
==============================
Test runnable/test18076.sh failed. The xtrace output:
+ source runnable/test18076.sh
++ output_file=test_results/runnable/test18076.log
++ echo 'import std.stdio; void main() { writeln("Success"); }'
++ /build/dmd/generated/linux/release/64/dmd -m64 -run -
+ finish 1
+ set +x
make[1]: *** [Makefile:156: test_results/runnable/test18076.sh.out] Error 1
make[1]: *** Waiting for unfinished jobs....
CC      libavcodec/hevcpred.o
CC      libavcodec/hnm4video.o
CC      libavcodec/hpeldsp.o
CC      libavcodec/hq_hqa.o
CC      libavcodec/hq_hqadata.o
CC      libavcodec/hq_hqadsp.o
CC      libavcodec/hqx.o
CC      libavcodec/hqxdsp.o
CC      libavcodec/hqxvlc.o
CC      libavcodec/htmlsubtitles.o
CC      libavcodec/huffman.o
CC      libavcodec/huffyuv.o
CC      libavcodec/huffyuvdec.o
CC      libavcodec/huffyuvdsp.o
CC      libavcodec/huffyuvenc.o
CC      libavcodec/huffyuvencdsp.o
CC      libavcodec/idcinvideo.o
CC      libavcodec/idctdsp.o
CC      libavcodec/iff.o
CC      libavcodec/iirfilter.o
CC      libavcodec/ilbcdec.o
CC      libavcodec/imc.o
CC      libavcodec/imgconvert.o
CC      libavcodec/imm4.o
--
CC      libavcodec/jrevdct.o
CC      libavcodec/jvdec.o
CC      libavcodec/kbdwin.o
CC      libavcodec/kgv1dec.o
CC      libavcodec/kmvc.o
CC      libavcodec/lagarith.o
CC      libavcodec/lagarithrac.o
CC      libavcodec/latm_parser.o
CC      libavcodec/lcldec.o
CC      libavcodec/lclenc.o
CC      libavcodec/libdav1d.o
CC      libavcodec/libmp3lame.o
CC      libavcodec/libopus.o
CC      libavcodec/libopusdec.o
CC      libavcodec/libopusenc.o
CC      libavcodec/libspeexdec.o
CC      libavcodec/libspeexenc.o
CC      libavcodec/libtheoraenc.o
CC      libavcodec/libvorbisdec.o
CC      libavcodec/libvorbisenc.o
CC      libavcodec/libvpx.o
CC      libavcodec/libvpxdec.o
CC      libavcodec/libvpxenc.o
CC      libavcodec/libx264.o
 ... runnable/xtest46_gc.d          -lowmem -Jrunnable -preview=rvaluerefparam -fPIC (-inline -release -g -O)
make: *** [Makefile:188: start_runnable_tests] Error 2
make: Leaving directory '/build/dmd/test'
builder for '/nix/store/k2hm3krpvyb5rsdz9mibrwdzppzpihvn-dmd-2.091.1.drv' failed with exit code 2
cannot build derivation '/nix/store/q9kyavcgy5i2a99mxd32a15lhk1zybqk-tilix-unstable-2019-10-02.drv': 1 dependencies couldn't be built
error: build of '/nix/store/q9kyavcgy5i2a99mxd32a15lhk1zybqk-tilix-unstable-2019-10-02.drv' failed

```
**Expected behavior**

**Screenshots**

**Additional context**

**Notify maintainers**

@midchildan @worldofpeace

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.10-zen1, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre237686.96069f7d890"`
 - nixpkgs: `/run/current-system/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97420

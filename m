From: "pandalanax" <pandalanax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webex: application doesn't start after some reboots
Date: Wed, 13 Sep 2023 13:08:48 +0000
Message-ID: <254950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254950
X-GitHub-Login: pandalanax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I installed application webex and was able to run it fine. After a couple(3-4) of reboots it does not start anymore. Nothing fancy that comes to my mind happened between those reboots.
possible related: #https://github.com/NixOS/nixpkgs/issues/227055

full ```strace webex```: https://0x0.st/HfGY.output

  tail -n 100
```
openat(AT_FDCWD, "/nix/store/05y2a6lrv74bndzi786prgf8h01rzwgj-libsecret-0.20.5/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/9gzw98jc64qkwd17a6qqm63w25zysi57-systemd-253.6/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/jyb9nwgpc8y6k3z4x5nn6bh3r495mw26-libxcb-1.14/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/swlbb7wmwkv4rk6lycmsnhjwa6k39dw1-libxkbcommon-1.5.0/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/v9xxk39prrjhrmpmmhsvsp2a47yhyn5h-libxcrypt-4.4.33/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/z5dlm8l0yzh4d3l2370lb1m2hfmcdfiy-libX11-1.8.6/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/l2vrqya50ivyknjkkialw9rfk0nwds5v-libXcomposite-0.4.5/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/k5jcl18c2dmw6cpbv1q85nh4hwacchk6-libXcursor-1.2.0/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0xi239ldgy90vywpyp4v4rjhhwq17paf-libXdamage-1.1.5/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/4zkhmhn9krccx97d2ad0z7fna278ksiv-libXext-1.3.4/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/c751zxvc7l3lp6y792g7mxk1k5ikpbyi-libXfixes-6.0.0/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0sylfkpwq0wvl5whrh0sh9ax7iwg3922-libXi-1.8/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nfki84ggsc95inqkj0jfjaxrdkx00jz9-libXrandr-1.5.2/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/pcj0rysjwcshrw9nwgvii19123a0cs1p-libXrender-0.9.10/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/8rqvajk0lsbdzgnyy17rw1j8pqjvzxq2-libXtst-1.2.3/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/l6ajlc57a0s2swqvin09p22wr1fd15b9-libxshmfence-1.3/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/srv1z1igfn2km62gjg88rk39y066mxbz-xcb-util-0.4.1/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/rfqrbg0ghcqhxypg76nyzvvbgjzz46nl-xcb-util-image-0.4.1/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/h8xnl7x78s37cji4v0k12mr7hzfxg2hq-libXScrnSaver-1.2.3/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/4fmk8ri08dy0b33bb6vgrxrvbjhqk4n5-xcb-util-keysyms-0.4.1/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wklk600dn2k8flv7k15fwicl362vhgx6-xcb-util-renderutil-0.3.10/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/y30h4iaa5lmq3055xyraj038cv3axvcy-xcb-util-wm-0.4.2/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/g6n75l18fhmlaagq08pwl1lyhvsnzk3z-tbb-2020.3/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/rl9adpkqnjm8anqhrmsaxqnxwyrb8mh3-wayland-1.22.0/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\220<\2\0\0\0\0\0"..., 832) = 832
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 784, 64) = 784
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f99b7071000
newfstatat(3, "", {st_mode=S_IFREG|0555, st_size=2252696, ...}, AT_EMPTY_PATH) = 0
pread64(3, "\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0"..., 784, 64) = 784
mmap(NULL, 1990000, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f99b6e8b000
mmap(0x7f99b6ead000, 1413120, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x22000) = 0x7f99b6ead000
mmap(0x7f99b7006000, 360448, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x17b000) = 0x7f99b7006000
mmap(0x7f99b705e000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1d3000) = 0x7f99b705e000
mmap(0x7f99b7064000, 52592, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f99b7064000
close(3)                                = 0
mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f99b6e88000
arch_prctl(ARCH_SET_FS, 0x7f99b6e88740) = 0
set_tid_address(0x7f99b6e88a10)         = 7210
set_robust_list(0x7f99b6e88a20, 24)     = 0
rseq(0x7f99b6e89060, 0x20, 0, 0x53053053) = 0
mprotect(0x7f99b705e000, 16384, PROT_READ) = 0
mprotect(0x7f99b7076000, 4096, PROT_READ) = 0
mprotect(0x7f99b707b000, 4096, PROT_READ) = 0
mprotect(0x560988602000, 4096, PROT_READ) = 0
mprotect(0x7f99b70b2000, 8192, PROT_READ) = 0
prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0
openat(AT_FDCWD, "/home/oskar/.local/share/Webex/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
newfstatat(3, "", {st_mode=S_IFDIR|0700, st_size=4096, ...}, AT_EMPTY_PATH) = 0
getrandom("\xef\xf7\x89\x7e\xee\x01\xa4\x60", 8, GRND_NONBLOCK) = 8
brk(NULL)                               = 0x560988fc8000
brk(0x560988fe9000)                     = 0x560988fe9000
close(3)                                = 0
openat(AT_FDCWD, "/home/oskar/.local/share/Webex/hostLogs/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
newfstatat(3, "", {st_mode=S_IFDIR|0700, st_size=4096, ...}, AT_EMPTY_PATH) = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/oskar/.local/share/Webex/hostLogs/webexhost.txt", O_WRONLY|O_CREAT|O_TRUNC, 0666) = 3
openat(AT_FDCWD, "/etc/localtime", O_RDONLY|O_CLOEXEC) = 4
newfstatat(4, "", {st_mode=S_IFREG|0444, st_size=2298, ...}, AT_EMPTY_PATH) = 0
newfstatat(4, "", {st_mode=S_IFREG|0444, st_size=2298, ...}, AT_EMPTY_PATH) = 0
read(4, "TZif2\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\t\0\0\0\t\0\0\0\0"..., 4096) = 2298
lseek(4, -1449, SEEK_CUR)               = 849
read(4, "TZif2\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\t\0\0\0\t\0\0\0\0"..., 4096) = 1449
close(4)                                = 0
newfstatat(3, "", {st_mode=S_IFREG|0644, st_size=0, ...}, AT_EMPTY_PATH) = 0
openat(AT_FDCWD, "/home/oskar/.local/share/WebexLauncher/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 4
newfstatat(4, "", {st_mode=S_IFDIR|0700, st_size=4096, ...}, AT_EMPTY_PATH) = 0
close(4)                                = 0
access("/home/oskar/.local/share/WebexLauncher/libWebexVersionSelector.so", F_OK) = 0
openat(AT_FDCWD, "/home/oskar/.local/share/WebexLauncher/libWebexVersionSelector.so", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0`\16\1\0\0\0\0\0"..., 832) = 832
newfstatat(4, "", {st_mode=S_IFREG|0644, st_size=857896, ...}, AT_EMPTY_PATH) = 0
mmap(NULL, 5051664, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f99b69b6000
mmap(0x7f99b6a00000, 2954512, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0) = 0x7f99b6a00000
munmap(0x7f99b69b6000, 303104)          = 0
munmap(0x7f99b6cd2000, 1791248)         = 0
mprotect(0x7f99b6acf000, 2093056, PROT_NONE) = 0
mmap(0x7f99b6cce000, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0xce000) = 0x7f99b6cce000
mmap(0x7f99b6cd1000, 1296, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f99b6cd1000
close(4)                                = 0
openat(AT_FDCWD, "/home/oskar/.local/share/WebexLauncher/glibc-hwcaps/x86-64-v3/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/home/oskar/.local/share/WebexLauncher/glibc-hwcaps/x86-64-v3", 0x7ffdca9680f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/oskar/.local/share/WebexLauncher/glibc-hwcaps/x86-64-v2/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/home/oskar/.local/share/WebexLauncher/glibc-hwcaps/x86-64-v2", 0x7ffdca9680f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/oskar/.local/share/WebexLauncher/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/home/oskar/.local/share/WebexLauncher", {st_mode=S_IFDIR|0700, st_size=4096, ...}, 0) = 0
openat(AT_FDCWD, "/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/jd99cyc0251p0i5y69w8mqjcai8mcq7h-xgcc-12.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/jd99cyc0251p0i5y69w8mqjcai8mcq7h-xgcc-12.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3", 0x7ffdca9680f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/jd99cyc0251p0i5y69w8mqjcai8mcq7h-xgcc-12.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/jd99cyc0251p0i5y69w8mqjcai8mcq7h-xgcc-12.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2", 0x7ffdca9680f0, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/jd99cyc0251p0i5y69w8mqjcai8mcq7h-xgcc-12.2.0-libgcc/lib/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/jd99cyc0251p0i5y69w8mqjcai8mcq7h-xgcc-12.2.0-libgcc/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}, 0) = 0
munmap(0x7f99b6a00000, 2954512)         = 0
newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2298, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2298, ...}, 0) = 0
write(3, "2023-09-13 14:57:34 Attempting t"..., 215) = 215
close(3)                                = 0
exit_group(1)                           = ?
+++ exited with 1 +++
```
### Steps To Reproduce
Unfortunately, i am not able to reproduce this behavior on my other machine and i don't know what triggers it on my work machine.
I did reinstall my system and webex worked fine, but then again no starting..

### Expected behavior
webex application starts

### Additional context
https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/networking/instant-messengers/webex/default.nix

### Notify maintainers

@uvNikita

### Metadata
```console
  ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.51, NixOS, 23.05 (Stoat), 23.05.3376.4c8cf44c5b94`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254950

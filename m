From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Fri, 17 Apr 2026 03:39:19 +0000
Message-ID: <259641.c4265095568@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-4265095568
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dont know if this is the place to mention this, but is anyone else getting this issue with cosmic screenshots?
```
           PID: 77068 (cosmic-screensh)
           UID: 1000 (spiderunderurbed)
           GID: 100 (users)
        Signal: 6 (ABRT)
     Timestamp: Fri 2026-04-17 15:36:24 NZST (7s ago)
  Command Line: cosmic-screenshot
    Executable: /nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot
 Control Group: /user.slice/user-1000.slice/session-12.scope
          Unit: session-12.scope
         Slice: user-1000.slice
       Session: 12
     Owner UID: 1000 (spiderunderurbed)
       Boot ID: ab8c00862ce94edfa0e97bf3882979d0
    Machine ID: 511b644bc6e14c588b91b62e176ca0ac
      Hostname: daspidercave
       Storage: /var/lib/systemd/coredump/core.cosmic-screensh.1000.ab8c00862ce94edfa0e97bf3882979d0.77068.1776396984000000.zst (present)
  Size on Disk: 50.2K
       Message: Process 77068 (cosmic-screensh) of user 1000 dumped core.
                
                Module /nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot without build-id.
                Module libgcc_s.so.1 without build-id.
                Stack trace of thread 77068:
                #0  0x00007f138469fdcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
                #1  0x00007f138464265e raise (libc.so.6 + 0x4265e)
                #2  0x00007f1384629350 abort (libc.so.6 + 0x29350)
                #3  0x0000558702fe6a7a _ZN3std3sys3pal4unix14abort_internal17h1252393c5529ccfcE (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x20a7a)
                #4  0x0000558702fe6b39 _ZN3std7process5abort17h7df0c7b9857474a6E (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x20b39)
                #5  0x0000558702fe6eb9 _RNvCshu4I594XYYe_7___rustc12___rust_abort (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x20eb9)
                #6  0x0000558702fe1839 _RNvCshu4I594XYYe_7___rustc18___rust_start_panic (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x1b839)
                #7  0x0000558702fe6d79 _RNvCshu4I594XYYe_7___rustc10rust_panic (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x20d79)
                #8  0x0000558703107207 _ZN3std9panicking15panic_with_hook17hb09a36a2026ab877E (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x141207)
                #9  0x0000558703107c77 _ZN3std9panicking13panic_handler28_$u7b$$u7b$closure$u7d$$u7d$17ha4299fe6dc67fbbcE (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x141c77)
                #10 0x0000558703107c29 _ZN3std3sys9backtrace26__rust_end_short_backtrace17hafec91f98267cfd4E (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x141c29)
                #11 0x0000558703107c1c _RNvCshu4I594XYYe_7___rustc17rust_begin_unwind (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x141c1c)
                #12 0x0000558702fde3eb _ZN4core9panicking9panic_fmt17h41b75fcbafe65d21E (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x183eb)
                #13 0x0000558702fde2c1 _ZN4core6result13unwrap_failed17hec126d4a1961cb02E (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x182c1)
                #14 0x000055870300ba38 _ZN17cosmic_screenshot4main28_$u7b$$u7b$closure$u7d$$u7d$17h3cc1b1df54c2923eE (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x45a38)
                #15 0x00005587030025c2 _ZN17cosmic_screenshot4main17hc60057beb2cd642aE (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x3c5c2)
                #16 0x000055870300e8b6 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h03b0f8b1f5e884eeE (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x488b6)
                #17 0x0000558703072236 main (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0xac236)
                #18 0x00007f138462b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #19 0x00007f138462b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #20 0x0000558702feeb75 _start (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x28b75)
                
                Stack trace of thread 77069:
                #0  0x00007f138472320d syscall (libc.so.6 + 0x12320d)
                #1  0x00005587030ed09b _ZN3std3sys4sync7condvar5futex7Condvar12wait_timeout17h1126b1eebfda20f9E (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x12709b)
                #2  0x00005587031231c2 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h5223c618104fda6dE (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x15d1c2)
                #3  0x0000558703125924 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h0d3e7f27ca123e5dE (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x15f924)
                #4  0x000055870311018b _ZN3std3sys6thread4unix6Thread3new12thread_start17h58b7137495120f59E (/nix/store/q9a6n2zbz5n25iw235w1xwwlf8v7c55m-cosmic-screenshot-1.0.8/bin/cosmic-screenshot + 0x14a18b)
                #5  0x00007f138469dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007f138472563c __clone3 (libc.so.6 + 0x12563c)
                ELF object binary architecture: AMD x86-64
```
If for the future i should open separate issues for problems i find with cosmic, please tell me.

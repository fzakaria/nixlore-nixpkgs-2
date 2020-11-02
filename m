From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Mon, 02 Nov 2020 12:24:17 +0000
Message-ID: <102306.c720440309@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#issuecomment-720440309
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/j9cg83qiydi3j82dqb862k06ql8fjf6h-watchman-4.9.0.drv' failed with exit code 2; last 10 log lines:
  watcher/fsevents.cpp:499:5: error: no matching function for call to 'CFRelease'
      CFRelease(fdref);
      ^~~~~~~~~
  /nix/store/cx86fgsqp9dkx2h88rq7q73hhh0an9fy-swift-corefoundation/Library/Frameworks/CoreFoundation.framework/Headers/CFBase.h:654:6: note: candidate function not viable: no known conversion from 'watchman::FileDescriptor' to 'CFTypeRef'
(aka 'const void *') for 1st argument; take the address of the argument with &
  void CFRelease(CFTypeRef cf);
       ^
  7 errors generated.
  make[1]: *** [Makefile:4099: watcher/watchman-fsevents.o] Error 1
  make[1]: Leaving directory '/private/tmp/nix-build-watchman-4.9.0.drv-0/source'
  make: *** [Makefile:1263: all] Error 2
```

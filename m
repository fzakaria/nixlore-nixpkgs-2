From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] indilib: 1.1.0 -> 1.8.6
Date: Tue, 03 Nov 2020 00:39:34 +0000
Message-ID: <102385.c720807023@nixpkgs.nixlore.dev>
In-Reply-To: <102385@nixpkgs.nixlore.dev>
References: <102385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102385#issuecomment-720807023
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 102385` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:
> 1 package built:
> 
> ```
> -- Found OpenGL: /nix/store/qmh5qmrxml57pmm156vrbbxh1pyygrgn-libGL-1.3.2/lib/libOpenGL.so
> -- Looking for drand48
> -- Looking for drand48 - found
> -- Found ZLIB: /nix/store/63x53nvrc8f3g302ral5sczhjqc5pf0d-zlib-1.2.11/lib/libz.so (found version "1.2.11")
> -- Looking for pthread.h
> -- Looking for pthread.h - found
> -- Performing Test CMAKE_HAVE_LIBC_PTHREAD
> -- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Failed
> -- Looking for pthread_create in pthreads
> -- Looking for pthread_create in pthreads - not found
> -- Looking for pthread_create in pthread
> -- Looking for pthread_create in pthread - found
> -- Found Threads: TRUE
> CMake Error at cmake/modules/FindNova.cmake:56 (message):
>   libnova not found.  Please install libnova development package.
> Call Stack (most recent call first):
>   kstars/CMakeLists.txt:1064 (find_package)
> 
> 
> -- Configuring incomplete, errors occurred!
> See also "/tmp/nix-build-kstars.drv-0/kstars-7acc527/build/CMakeFiles/CMakeOutput.log".
> See also "/tmp/nix-build-kstars.drv-0/kstars-7acc527/build/CMakeFiles/CMakeError.log".
> builder for '/nix/store/sa1n9zgzhpf1jr2jcs2wykizmlhc7aqc-kstars.drv' failed with exit code 1
> ```

Latest commit fixes kstars (and updates it to 3.4.3). It also applies patches to support telescope control via the indilib binaries in the nix store.

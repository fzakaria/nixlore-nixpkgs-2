From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: 5.4.2 -> 5.4.3
Date: Sat, 06 May 2023 20:16:30 +0000
Message-ID: <230280.c1537215924@nixpkgs.nixlore.dev>
In-Reply-To: <230280@nixpkgs.nixlore.dev>
References: <230280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230280#issuecomment-1537215924
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
   5 5.4.3 (2023-05-04)
   6 
   7     * All fixes from 5.2.12
   8 
   9     * Features in the CMake build can now be disabled as CMake cache
  10       variables, similar to the Autotools build.
  11 
  12     * Minor update to the Croatian translation.
[...]
 690 5.2.12 (2023-05-04)
 691 
 692     * Fixed a build system bug that prevented building liblzma as a
 693       shared library when configured with --disable-threads. This bug
 694       affected releases 5.2.6 to 5.2.11 and 5.4.0 to 5.4.2.
 695 
 696     * Include <intrin.h> for Windows intrinsic functions where they are
 697       needed. This fixed a bug that prevented building liblzma using
 698       clang-cl on Windows.
 699 
 700     * Minor update to the Croatian translation. The small change
 701       applies to a string in both 5.2 and 5.4 branches.

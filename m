From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 24.3 -> 25.1
Date: Sun, 18 Dec 2022 12:12:09 +0000
Message-ID: <205988.c1356785211@nixpkgs.nixlore.dev>
In-Reply-To: <205988@nixpkgs.nixlore.dev>
References: <205988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205988#issuecomment-1356785211
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Please let me know if this is not OK and the patch should be fixed :)

ofBorg complaining:

> [ 82%] Building CXX object Source/CMakeFiles/CMakeLib.dir/cmGlobalXCodeGenerator.cxx.o
> /tmp/nix-build-cmake-boot-3.25.1.drv-0/cmake-3.25.1/Source/cmGlobalXCodeGenerator.cxx:61:14: fatal error: 'ApplicationServices/ApplicationServices.h' file not found
> \#    include <ApplicationServices/ApplicationServices.h>
>              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 1 error generated.
> make[2]: *** [Source/CMakeFiles/CMakeLib.dir/build.make:4696: Source/CMakeFiles/CMakeLib.dir/cmGlobalXCodeGenerator.cxx.o] Error 1
> make[1]: *** [CMakeFiles/Makefile2:2115: Source/CMakeFiles/CMakeLib.dir/all] Error 2
> make: *** [Makefile:166: all] Error 2

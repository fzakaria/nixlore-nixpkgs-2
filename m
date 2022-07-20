From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.301 -> 6.0.400, refactor to streamline dotnet updates
Date: Wed, 20 Jul 2022 09:23:08 +0000
Message-ID: <181512.c1190039438@nixpkgs.nixlore.dev>
In-Reply-To: <181512@nixpkgs.nixlore.dev>
References: <181512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181512#issuecomment-1190039438
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built it remote, so do not get full log back. And it is to big to build on my laptop. But for example `netcoredbg` fail with 
```
[ 28%] Linking CXX executable example
Subprocess aborted
make[2]: *** [src/CMakeFiles/netcoredbg.dir/build.make:86: src/generrmsg/generrmsg.csproj] Error 1
make[1]: *** [CMakeFiles/Makefile2:226: src/CMakeFiles/netcoredbg.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 28%] Built target example
make: *** [Makefile:156: all] Error 2
error: builder for '/nix/store/1sqhjf20rydm2csslkp0ysqhi0vpvjbv-netcoredbg-2.0.0-895.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/fy10jpsqafy0p4cl7mbjz5a5hdlrv9j5-netcoredbg-2.0.0-895.drv' failed to build

```

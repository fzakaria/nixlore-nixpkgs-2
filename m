From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix build
Date: Mon, 03 Aug 2020 06:59:08 +0000
Message-ID: <94559.c667842622@nixpkgs.nixlore.dev>
In-Reply-To: <94559@nixpkgs.nixlore.dev>
References: <94559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94559#issuecomment-667842622
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed on darwin:
```
  [ 96%] Building CXX object CMakeFiles/zigcompiler.dir/src/os.cpp.o
  /private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-zig-0.6.0.drv-0/source/src/os.cpp:1105:9: error: use of undeclared identifier 'futimens'
      if (futimens(file, times) == -1) {
          ^
  1 error generated.
  make[2]: *** [CMakeFiles/zigcompiler.dir/build.make:304: CMakeFiles/zigcompiler.dir/src/os.cpp.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:225: CMakeFiles/zigcompiler.dir/all] Error 2
  make: *** [Makefile:150: all] Error 2
cannot build derivation '/nix/store/7yngkkv0hszyjkqg4c7ahzbqga6wl9m7-env.drv': 1 dependencies couldn't be built
```

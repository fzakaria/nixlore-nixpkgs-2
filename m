From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OrcaSlicer
Date: Sun, 23 Jul 2023 05:32:01 +0000
Message-ID: <239390.c1646751521@nixpkgs.nixlore.dev>
In-Reply-To: <239390@nixpkgs.nixlore.dev>
References: <239390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239390#issuecomment-1646751521
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hit an issue with linking, haven't been able to figure out what it is.
```
[100%] Linking CXX executable orca-slicer
/nix/store/r5x7gyddzwml0h9g7gg7r6zlwpdzc10a-binutils-2.40/bin/ld: cannot find -lcereal: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [src/CMakeFiles/OrcaSlicer.dir/build.make:186: src/orca-slicer] Error 1
make[1]: *** [CMakeFiles/Makefile2:522: src/CMakeFiles/OrcaSlicer.dir/all] Error 2
make: *** [Makefile:146: all] Error 2
error: boost::bad_format_string: format-string is ill-formed
```
Keep an eye on #206495, once that is in it will be much easier to follow up with OrcaSlicer. If I can get this issue figured out I'll make a flake for it.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conv{bin,img,font}: init at {3.0,8.3,1.0}
Date: Sat, 31 Oct 2020 11:39:09 +0000
Message-ID: <102017.c719922106@nixpkgs.nixlore.dev>
In-Reply-To: <102017@nixpkgs.nixlore.dev>
References: <102017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102017#issuecomment-719922106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102017` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- convimg

  2 packages built:

- convbin
- convfont
```
ld: warning: ld: warning: ignoring file obj/output-c.o, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0xB0 0x42 0x00 0x00 )
ignoring file obj/deps/libyaml/src/parser.o, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0xB8 0x8B 0x00 0x00 )
ld: warning: ignoring file obj/deps/libyaml/src/dumper.o, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x4C 0x37 0x00 0x00 )
ld: warning: ignoring file obj/deps/libyaml/src/scanner.o, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x7C 0x65 0x01 0x00 )
ld: warning: ignoring file obj/deps/libyaml/src/loader.o, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x80 0x41 0x00 0x00 )
ld: warning: ignoring file obj/deps/libyaml/src/reader.o, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0xAC 0x2E 0x00 0x00 )
Undefined symbols for architecture x86_64:
  "_main", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:87: bin/convimg] Error 1
builder for '/nix/store/226hmyqiqzvm4ziq4f227bm4zixvsqyi-convimg-8.3.drv' failed with exit code 2
error: build of '/nix/store/226hmyqiqzvm4ziq4f227bm4zixvsqyi-convimg-8.3.drv' failed
```

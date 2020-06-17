From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cachix: Remove profiling override on GHC >=8.8
Date: Wed, 17 Jun 2020 18:27:01 +0000
Message-ID: <90684.c645544294@nixpkgs.nixlore.dev>
In-Reply-To: <90684@nixpkgs.nixlore.dev>
References: <90684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90684#issuecomment-645544294
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, doesn't seem to work on darwin! Any ideas?

```
Building library for cachix-0.3.8..
[ 1 of 20] Compiling Cachix.Client.Config.Orphans ( src/Cachix/Client/Config/Orphans.hs, dist/build/Cachix/Client/Config/Orphans.o )
[...]
[11 of 20] Compiling Cachix.Client.Store ( src/Cachix/Client/Store.hs, dist/build/Cachix/Client/Store.o )
ld: warning: ld: warning: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation, ignoring unexpected dylib file/nix/store/hpid8hp7cqyhgmsq85f0aghrdawmkxpv-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file

ld: warning: /nix/store/hpid8hp7cqyhgmsq85f0aghrdawmkxpv-libiconv-osx-10.12.6/lib/libiconv.dylib, ignoring unexpected dylib file
ld: warning: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation, ignoring unexpected dylib file
[12 of 20] Compiling Cachix.Client.URI ( src/Cachix/Client/URI.hs, dist/build/Cachix/Client/URI.o )
[...]
[20 of 20] Compiling Cachix.Client    ( src/Cachix/Client.hs, dist/build/Cachix/Client.o )
[ 1 of 20] Compiling Cachix.Client.Config.Orphans ( src/Cachix/Client/Config/Orphans.hs, dist/build/Cachix/Client/Config/Orphans.p_o )
error: invalid argument '-std=c++17' not allowed with 'C'
`clang++' failed in phase `C Compiler'. (Exit code: 1)
builder for '/nix/store/r79y2l4gm64dymng6646ik0sxkibq01m-cachix-0.3.8.drv' failed with exit code 1
error: build of '/nix/store/r79y2l4gm64dymng6646ik0sxkibq01m-cachix-0.3.8.drv' failed
```

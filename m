From: "dxu-anduril" <dxu-anduril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: impossible to link (ld / clang) liboping on macOS Big Sur 11 Beta
Date: Mon, 10 May 2021 16:33:44 +0000
Message-ID: <91748.c836931412@nixpkgs.nixlore.dev>
In-Reply-To: <91748@nixpkgs.nixlore.dev>
References: <91748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91748#issuecomment-836931412
X-GitHub-Login: dxu-anduril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

```[nix-shell:~]$ clang -v
clang version 7.1.0 (tags/RELEASE_710/final)
Target: x86_64-apple-darwin20.4.0
Thread model: posix
InstalledDir: /nix/store/dh68ik9djfrwp9mj2pjrm51xy7y1h2m2-clang-7.1.0/bin

[nix-shell:~]$ ld -v
@(#)PROGRAM:ld  PROJECT:ld64-450.3
BUILD 00:25:07 Apr  7 2021
configured to support archs: armv6 armv7 armv7s arm64 arm64e arm64_32 i386 x86_64 x86_64h armv6m armv7k armv7m armv7em (tvOS)
Library search paths:
	/nix/store/gr1h05c4vc7bzd9c36ffxpb0i4syd29f-libc++-7.1.0/lib
	/nix/store/cwkfvxlaz3kzlnpal3qwa252sdyib8bk-libc++abi-7.1.0/lib
	/nix/store/iqi487rh0xp0bxhgch2fw0k1imk63lri-compiler-rt-7.1.0/lib
	/nix/store/gr1h05c4vc7bzd9c36ffxpb0i4syd29f-libc++-7.1.0/lib
	/nix/store/cwkfvxlaz3kzlnpal3qwa252sdyib8bk-libc++abi-7.1.0/lib
	/nix/store/iqi487rh0xp0bxhgch2fw0k1imk63lri-compiler-rt-7.1.0/lib
	/nix/store/yv4y2bk6lljglc9ypf39akngs0qanb1r-Libsystem-osx-10.12.6/lib
Framework search paths:
ld: no object files specified
```
The results look comparable although I notice that mine searches Libsystem-osx instead of Libsystem. Is that potentially an issue?

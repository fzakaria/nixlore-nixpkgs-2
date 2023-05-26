From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpuid2cpuflags: init at version 12
Date: Fri, 26 May 2023 09:34:14 +0000
Message-ID: <233195.c1564103148@nixpkgs.nixlore.dev>
In-Reply-To: <233195@nixpkgs.nixlore.dev>
References: <233195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233195#issuecomment-1564103148
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _It does not generate Gentoo-specific CPU-specific USE-flags._ It spits out some CPU-specific compiler optimization flags for the machine you run it on.

It does not print anything readily usable by the compiler. How do you use the output? Let's try an example then. Here is the example on my machine: 

```
$ nix run github:NixOS/nixpkgs/pull/233195/merge#cpuid2cpuflags
CPU_FLAGS_X86: aes avx avx2 f16c fma3 mmx mmxext pclmul popcnt rdrand sha sse sse2 sse3 sse4_1 sse4_2 sse4a ssse3
```

What can I do with `sse4_2`?

From: "olynch" <olynch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Dev
Date: Fri, 23 Oct 2020 15:22:36 +0000
Message-ID: <101223.c715409312@nixpkgs.nixlore.dev>
In-Reply-To: <101223@nixpkgs.nixlore.dev>
References: <101223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101223#issuecomment-715409312
X-GitHub-Login: olynch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get an error when I run edge from your overlay:

```
[1023/171818.277793:WARNING:process_reader_linux.cc(125)] no stack mapping
[1023/171818.277847:WARNING:process_reader_linux.cc(125)] no stack mapping
[1023/171818.283521:ERROR:elf_dynamic_array_reader.h(61)] tag not found
[1023/171818.283556:ERROR:process_memory_range.cc(75)] read out of range
[30430:30430:0100/000000.373734:ERROR:sandbox_linux.cc(374)] InitializeSandbox() called with multiple threads in process gpu-process.
fish: 'microsoft-edge-dev' terminated by signal SIGTRAP (Trace or breakpoint trap)
```

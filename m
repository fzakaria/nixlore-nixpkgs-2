From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bingrep: 0.8.2 -> 0.8.5
Date: Thu, 21 Jan 2021 20:57:02 +0000
Message-ID: <110373.r573729250@nixpkgs.nixlore.dev>
In-Reply-To: <110373@nixpkgs.nixlore.dev>
References: <110373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110373#pullrequestreview-573729250
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/110373#issuecomment-764922940)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-110373]$ ./results/bingrep/bin/bingrep /bin/ls
ELF DYN X86_64-little-endian @ 0x6b60:

e_phoff: 0x40 e_shoff: 0x22318 e_flags: 0x0 e_ehsize: 64 e_phentsize: 56 e_phnum: 13 e_shentsize: 64 e_shnum: 31 e_shstrndx: 30

ProgramHeaders(13):
  Idx   Type              Flags   Offset     Vaddr      Paddr      Filesz     Memsz      Align   
  0     PT_PHDR           R       0x40       0x40       0x40       0x2d8      0x2d8      0x8 
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>

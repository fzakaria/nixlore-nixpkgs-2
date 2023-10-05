From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect failing to build with clang 16
Date: Thu, 05 Oct 2023 09:59:34 +0000
Message-ID: <259156.c1748525176@nixpkgs.nixlore.dev>
In-Reply-To: <259156@nixpkgs.nixlore.dev>
References: <259156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259156#issuecomment-1748525176
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ otool -f /nix/store/lvshf2cdsip1bpcc9m702ysl9z5v8qpw-libredirect-0/lib/libredirect.dylib
Fat headers
fat_magic 0xcafebabe
nfat_arch 3
architecture 0
    cputype 16777223
    cpusubtype 3
    capabilities 0x0
    offset 4096
    size 23104
    align 2^12 (4096)
architecture 1
    cputype 16777228
    cpusubtype 0
    capabilities 0x0
    offset 32768
    size 55936
    align 2^14 (16384)
architecture 2
    cputype 16777228
    cpusubtype 2
    capabilities 0x0
    offset 98304
    size 55440
    align 2^14 (16384)
```

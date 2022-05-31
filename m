From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbpf: Use kernel sources instead of mirror
Date: Tue, 31 May 2022 17:11:34 +0000
Message-ID: <175622.c1142399393@nixpkgs.nixlore.dev>
In-Reply-To: <175622@nixpkgs.nixlore.dev>
References: <175622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175622#issuecomment-1142399393
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default (5.15).  I expect you turned off sandboxing.  That might also be contributing e.g. to (header) version mismatches in other builds and other impurities.
```
       >   GEN     bpf_helper_defs.h
       > sh: /build/linux-5.15.43/scripts/bpf_doc.py: /usr/bin/env: bad interpreter: No such file or directory
       > make[1]: *** [Makefile:161: bpf_helper_defs.h] Error 126
```

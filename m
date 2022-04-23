From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchSourcetimePath(Bash|Csh|Fish|Posix): init; root: fix thisroot.* setxrd.*
Date: Sat, 23 Apr 2022 01:03:45 +0000
Message-ID: <169579.c1107118502@nixpkgs.nixlore.dev>
In-Reply-To: <169579@nixpkgs.nixlore.dev>
References: <169579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169579#issuecomment-1107118502
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/rf3vrqywrdiy029hymva2y1s9jpm3dn5-llvm-9.0.1.drv' failed with exit code 1;
       last 10 log lines:
       can't find file to patch at input line 5
       Perhaps you used the wrong -p or --strip option?
       The text leading up to this was:
       > --------------------------
       > |diff --git a/llvm/tools/llvm-readobj/ELFDumper.cpp b/llvm/tools/llvm-readobj/ELFDumper.cpp
       > |index 4e1cb7d544e7..972d41ea104b 100644
       > |--- a/llvm/tools/llvm-readobj/ELFDumper.cpp
       > |+++ b/llvm/tools/llvm-readobj/ELFDumper.cpp
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 1 out of 1 hunk ignored
       For full logs, run 'nix log /nix/store/rf3vrqywrdiy029hymva2y1s9jpm3dn5-llvm-9.0.1.drv'.
```

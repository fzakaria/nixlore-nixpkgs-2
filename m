From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.xnu: update and restructure
Date: Thu, 28 Jan 2021 09:14:06 +0000
Message-ID: <110840.c768913055@nixpkgs.nixlore.dev>
In-Reply-To: <110840@nixpkgs.nixlore.dev>
References: <110840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110840#issuecomment-768913055
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks so much for working on this! I think the darwin internals are over my head, but I can build and test if that is of any help.

On PR head commit:

```
Apple header list is inconsistent, please ensure no header file is unexpectedly dropped.
--- Listed in appleHeaders
+++ Found in /nix/store/kkgbkygkaav2wslp5xsis1cv3c3lli5p-Libsystem-1238.60.2-osx-10.12.6/include
@@ -866,6 +866,7 @@
 sys__types.modulemap
 sys_cdefs.modulemap
 sys_types.modulemap
+sysdir.h
 sysexits.h
 syslog.h
 tar.h

builder for '/nix/store/908zkjawni7kqzx8pzfg8qqni712sxnf-Libsystem-1238.60.2-osx-10.12.6.drv' failed with exit code 1
```

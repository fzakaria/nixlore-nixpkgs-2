From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Sat, 07 Oct 2023 08:35:09 +0000
Message-ID: <258614.c1751651532@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1751651532
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lldb's patches need updating
```
% nix-build . -A pkgs.llvmPackages_17.lldb
this derivation will be built:
  /nix/store/p0qfg8g5816a8dh1hn1r83ggy6yy6r0z-lldb-17.0.2.drv
building '/nix/store/p0qfg8g5816a8dh1hn1r83ggy6yy6r0z-lldb-17.0.2.drv'...
unpacking sources
unpacking source archive /nix/store/gn39cv9a659pg2ywbsybf6d0rfw42nb3-lldb-src-17.0.2
source root is lldb-src-17.0.2/lldb
patching sources
applying patch /nix/store/g79600ya7lfg47ikp0lhl9n8wmw8g98a-resource-dir.patch
patching file cmake/modules/LLDBConfig.cmake
Hunk #1 FAILED at 290.
1 out of 1 hunk FAILED -- saving rejects to file cmake/modules/LLDBConfig.cmake.rej
error: builder for '/nix/store/p0qfg8g5816a8dh1hn1r83ggy6yy6r0z-lldb-17.0.2.drv' failed with exit code 1;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/gn39cv9a659pg2ywbsybf6d0rfw42nb3-lldb-src-17.0.2
       > source root is lldb-src-17.0.2/lldb
       > patching sources
       > applying patch /nix/store/g79600ya7lfg47ikp0lhl9n8wmw8g98a-resource-dir.patch
       > patching file cmake/modules/LLDBConfig.cmake
       > Hunk #1 FAILED at 290.
       > 1 out of 1 hunk FAILED -- saving rejects to file cmake/modules/LLDBConfig.cmake.rej
       For full logs, run 'nix log /nix/store/p0qfg8g5816a8dh1hn1r83ggy6yy6r0z-lldb-17.0.2.drv'.
```

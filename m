From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{7-12}.compiler-rt: install resource files to DATADIR
Date: Sat, 15 May 2021 12:55:48 +0000
Message-ID: <123103.c841655224@nixpkgs.nixlore.dev>
In-Reply-To: <123103@nixpkgs.nixlore.dev>
References: <123103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123103#issuecomment-841655224
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> echo nix-build -A\ llvmPackages_{7,8,9,10,11,12}.stdenv.cc | sh | while read line
                                                          ls $line/resource-root/share/
                                                      end
asan_blacklist.txt  cfi_blacklist.txt  dfsan_abilist.txt  hwasan_blacklist.txt  msan_blacklist.txt
asan_blacklist.txt  cfi_blacklist.txt  dfsan_abilist.txt  hwasan_blacklist.txt  msan_blacklist.txt
asan_blacklist.txt  cfi_blacklist.txt  dfsan_abilist.txt  hwasan_blacklist.txt  msan_blacklist.txt
asan_blacklist.txt  cfi_blacklist.txt  dfsan_abilist.txt  hwasan_blacklist.txt  msan_blacklist.txt
asan_blacklist.txt  cfi_blacklist.txt  dfsan_abilist.txt  hwasan_blacklist.txt  msan_blacklist.txt
asan_blacklist.txt  cfi_blacklist.txt  dfsan_abilist.txt  hwasan_blacklist.txt  msan_blacklist.txt
```

From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] llvmPackages_{7-12} stdenvs: link all resource files from compiler-rt
Date: Sat, 15 May 2021 15:12:48 +0000
Message-ID: <123121.c841677938@nixpkgs.nixlore.dev>
In-Reply-To: <123121@nixpkgs.nixlore.dev>
References: <123121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123121#issuecomment-841677938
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

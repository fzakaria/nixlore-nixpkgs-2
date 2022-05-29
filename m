From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss-glx: fix build
Date: Sun, 29 May 2022 16:37:40 +0000
Message-ID: <175287.c1140483830@nixpkgs.nixlore.dev>
In-Reply-To: <175287@nixpkgs.nixlore.dev>
References: <175287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175287#issuecomment-1140483830
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:

```
builder for '/nix/store/qlygmh842pwwv6ix7pykgs2hxm0kj879-rss-glx-0.9.1.drv' failed with exit code 2; last 10 log lines:
  /nix/store/2b99rpx8zwdjjqkrvk7kqgn9mxhiidjy-binutils-2.38/bin/ld: /nix/store/8yphmqqn2wpp6aq3iid9i1bkx312lgqj-libheif-1.12.0/lib/libheif.so.1: undefined reference to `std::__exception_ptr::exception_ptr::_M_release()@CXXABI_1.3.13'
  /nix/store/2b99rpx8zwdjjqkrvk7kqgn9mxhiidjy-binutils-2.38/bin/ld: /nix/store/8yphmqqn2wpp6aq3iid9i1bkx312lgqj-libheif-1.12.0/lib/libheif.so.1: undefined reference to `std::__exception_ptr::exception_ptr::_M_addref()@CXXABI_1.3.13'
  collect2: error: ld returned 1 exit status
  make[3]: *** [Makefile:578: drempels] Error 1
  make[3]: Leaving directory '/build/rss-glx_0.9.1/src'
  make[2]: *** [Makefile:1037: all-recursive] Error 1
  make[2]: Leaving directory '/build/rss-glx_0.9.1/src'
  make[1]: *** [Makefile:312: all-recursive] Error 1
  make[1]: Leaving directory '/build/rss-glx_0.9.1'
  make: *** [Makefile:241: all] Error 2
```

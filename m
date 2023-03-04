From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.2.19 -> 2.3.4
Date: Sat, 04 Mar 2023 18:52:29 +0000
Message-ID: <219237.c1454840176@nixpkgs.nixlore.dev>
In-Reply-To: <219237@nixpkgs.nixlore.dev>
References: <219237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219237#issuecomment-1454840176
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The grpc gem fails to build for me on macos 10.15:

```
strip: error: symbols referenced by indirect symbol table entries that can't be stripped in: /nix/store/qhhd273h03yl562ssid1kbhlczjfj6dv-ruby2.7.7-grpc-1.52.0/lib/ruby/gems/2.7.0/gems/grpc-1.52.0/src/ruby/ext/grpc/grpc_c.bundle
_CFBundleGetVersionNumber
_CFRelease
_CFStringGetCString
_CFStringGetLength
_CFStringGetMaximumSizeForEncoding
_CFTimeZoneCopyDefault
_CFTimeZoneGetName
__Unwind_Resume
__ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE5rfindEcm
...
...
```

apparently on ofborg too.

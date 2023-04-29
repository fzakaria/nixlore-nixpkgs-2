From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.2.19 -> 2.3.4
Date: Sat, 29 Apr 2023 21:47:35 +0000
Message-ID: <225136.c1528879956@nixpkgs.nixlore.dev>
In-Reply-To: <225136@nixpkgs.nixlore.dev>
References: <225136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225136#issuecomment-1528879956
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although it does fail to build on darwin, that's not the error that I get. I get:

```
strip: error: symbols referenced by indirect symbol table entries that can't be stripped in: /nix/store/2378mz57ggbsq5fi0ivx89k3iw77ad3x-ruby2.7.8-grpc-1.53.0/lib/ruby/gems/2.7.0/gems/grpc-1.53.0/src/ruby/ext/grpc/grpc_c.bundle
_CFBundleGetVersionNumber
_CFRelease
_CFStringGetCString
_CFStringGetLength
_CFStringGetMaximumSizeForEncoding
_CFTimeZoneCopyDefault
_CFTimeZoneGetName
__Unwind_Resume
__ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE5rfindEcm
__ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE7compareEmmPKc
[...]
```

And that list goes on.

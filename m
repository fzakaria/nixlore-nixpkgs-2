From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pappl: init at 1.0.0
Date: Fri, 25 Dec 2020 22:41:14 +0000
Message-ID: <107009.c751296822@nixpkgs.nixlore.dev>
In-Reply-To: <107009@nixpkgs.nixlore.dev>
References: <107009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107009#issuecomment-751296822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107009` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pappl
```
3 warnings generated.
Compiling job-accessors.c...
In file included from device-usb.c:15:
In file included from ./device-private.h:17:
./base-private.h:43:13: warning: 'strlcpy' macro redefined [-Wmacro-redefined]
#    define strlcpy(dst,src,dstsize) _pappl_strlcpy(dst,src,dstsize)
            ^
/nix/store/r913a0b23i21r8y4x8kgx024gms9lvx9-Libsystem-osx-10.12.6/include/secure/_string.h:104:9: note: previous definition is here
#define strlcpy(dest, src, len)                                 \
        ^
In file included from dnssd.c:15:
In file included from ./pappl-private.h:19:
In file included from ./dnssd-private.h:18:
./base-private.h:43:13: warning: 'strlcpy' macro redefined [-Wmacro-redefined]
#    define strlcpy(dst,src,dstsize) _pappl_strlcpy(dst,src,dstsize)
            ^
/nix/store/r913a0b23i21r8y4x8kgx024gms9lvx9-Libsystem-osx-10.12.6/include/secure/_string.h:104:9: note: previous definition is here
#define strlcpy(dest, src, len)                                 \
        ^
dnssd.c:267:10: error: use of undeclared identifier 'kDNSServiceErr_DefunctConnection'; did you mean 'kDNSServiceFlagsShareConnection'?
    case kDNSServiceErr_DefunctConnection :
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         kDNSServiceFlagsShareConnection
/nix/store/r913a0b23i21r8y4x8kgx024gms9lvx9-Libsystem-osx-10.12.6/include/dns_sd.h:277:5: note: 'kDNSServiceFlagsShareConnection' declared here
    kDNSServiceFlagsShareConnection     = 0x4000,
    ^
1 warning and 1 error generated.
make[1]: *** [../Makedefs:72: dnssd.o] Error 1
make[1]: *** Waiting for unfinished jobs....
1 warning generated.
In file included from job-accessors.c:14:
In file included from ./pappl-private.h:19:
In file included from ./dnssd-private.h:18:
./base-private.h:43:13: warning: 'strlcpy' macro redefined [-Wmacro-redefined]
#    define strlcpy(dst,src,dstsize) _pappl_strlcpy(dst,src,dstsize)
            ^
/nix/store/r913a0b23i21r8y4x8kgx024gms9lvx9-Libsystem-osx-10.12.6/include/secure/_string.h:104:9: note: previous definition is here
#define strlcpy(dest, src, len)                                 \
        ^
1 warning generated.
1 warning generated.
make[1]: Leaving directory '/private/tmp/nix-build-pappl-1.0.0.drv-0/source/pappl'
make: *** [Makefile:28: all] Error 1
```

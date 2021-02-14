From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 6.1 -> 6.2
Date: Sun, 14 Feb 2021 23:13:04 +0000
Message-ID: <113140.c778858227@nixpkgs.nixlore.dev>
In-Reply-To: <113140@nixpkgs.nixlore.dev>
References: <113140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113140#issuecomment-778858227
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:
```
builder for '/nix/store/wbfvyqlb17wak6b4c2ij5ad5n8nvhvjc-wine-6.2-staging.drv' failed with exit code 2; last 10 log lines:
  tools/winebuild/winebuild -w --def -o dlls/wmvcore/libwmvcore.def --export dlls/wmvcore/wmvcore.spec
  tools/winebuild/winebuild -w --def -o dlls/wsdapi/libwsdapi.def --export dlls/wsdapi/wsdapi.spec
  tools/winebuild/winebuild -w --def -o dlls/wsnmp32/libwsnmp32.def --export dlls/wsnmp32/wsnmp32.spec
  tools/winebuild/winebuild -w --def -o dlls/mswsock/libmswsock.def --export dlls/mswsock/mswsock.spec
  tools/winebuild/winebuild -w --def -o dlls/wtsapi32/libwtsapi32.def --export dlls/wtsapi32/wtsapi32.spec
  tools/winebuild/winebuild -w --def -o dlls/x3daudio1_7/libx3daudio1_7.def --export dlls/x3daudio1_7/x3daudio1_7.spec
  tools/sfnt2fon/sfnt2fon -q -o fonts/coue1255.fon fonts/courier.ttf -d 128 13,1255,8
  Error: Cannot open face fonts/courier.ttf
  make: *** [Makefile:149640: fonts/coue1255.fon] Error 1
  make: *** Waiting for unfinished jobs....
```

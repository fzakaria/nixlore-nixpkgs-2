From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: 4.2.1 -> 4.3.0
Date: Sun, 10 Oct 2021 18:41:08 +0000
Message-ID: <141090.c939532072@nixpkgs.nixlore.dev>
In-Reply-To: <141090@nixpkgs.nixlore.dev>
References: <141090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141090#issuecomment-939532072
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:

```
builder for '/nix/store/20qgg23xpy1ykam4hriv1f7bixd4ia2x-driftnet-1.3.0.drv' failed with exit code 2; last 10 log lines:
    194 |         { NULL, NULL } // sentinel
        |         ^
  httpd.c:194:9: note: (near initialization for 'mount')
  httpd.c:194:9: warning: excess elements in struct initializer
  httpd.c:194:9: note: (near initialization for 'mount')
  make[2]: *** [Makefile:375: httpd.o] Error 1
  make[2]: Leaving directory '/build/source/src/http_display'
  make[1]: *** [Makefile:454: all-recursive] Error 1
  make[1]: Leaving directory '/build/source/src'
  make: *** [Makefile:428: all-recursive] Error 1
```

(though it builds happily on macos 10.15, perhaps a gcc thing?)

From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: 8.8.0 -> 8.8.1
Date: Mon, 31 Oct 2022 00:00:55 +0000
Message-ID: <198701.c1296384068@nixpkgs.nixlore.dev>
In-Reply-To: <198701@nixpkgs.nixlore.dev>
References: <198701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198701#issuecomment-1296384068
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin/intel:
```
       > In file included from /nix/store/qlri4s3662flhy1y3lzq8j1hpvnf8xnp-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/Foundation.h:87:
       > In file included from /nix/store/qlri4s3662flhy1y3lzq8j1hpvnf8xnp-apple-framework-Foundation-11.0.0/Library/Frameworks/Foundation.framework/Headers/NSURLCredential.h:9:
       > In file included from /nix/store/a3wz3bgl85yy9g0l2nlys7y05z76lgbg-apple-framework-Security-11.0.0/Library/Frameworks/Security.framework/Headers/Security.h:87:
       > /nix/store/a3wz3bgl85yy9g0l2nlys7y05z76lgbg-apple-framework-Security-11.0.0/Library/Frameworks/Security.framework/Headers/SecCode.h:35:10: fatal error: 'xpc/xpc.h' file not found
       > #include <xpc/xpc.h>
       >          ^~~~~~~~~~~
       > 1 error generated.
       > redo      bin/nncp-ack (exit 2)
       > redo    bin/all (exit 1)
       > redo  install (exit 1)
```

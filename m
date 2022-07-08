From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310Packages.unrardll fails on darwin
Date: Fri, 08 Jul 2022 01:10:34 +0000
Message-ID: <179271.c1178425604@nixpkgs.nixlore.dev>
In-Reply-To: <179271@nixpkgs.nixlore.dev>
References: <179271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179271#issuecomment-1178425604
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The .so dependency should be fixed up:

```
/nix/store/k7zjjagwjz6m9lfb87i8457a17didyqq-python3.10-unrardll-0.1.5/lib/python3.10/site-packages/unrardll/unrar.cpython-310-darwin.so:
        libunrar.so (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/1mxqsldzckyjw8a43fbcrkmjd0isc206-libcxx-11.1.0/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
```

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltk: build with cmake and fix license
Date: Tue, 09 Mar 2021 22:48:07 +0000
Message-ID: <112307.c794562444@nixpkgs.nixlore.dev>
In-Reply-To: <112307@nixpkgs.nixlore.dev>
References: <112307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112307#issuecomment-794562444
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tigervnc` doesn't build:

```
/nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/ld: /nix/store/l766aja1115g02hff4fwcbwag7rrvgrp-fltk-1.3.5/lib/libfltk.a(Fl_Window_shape.cxx.o): undefined reference to symbol 'dlsym@@GLIBC_2.2.5'
```

Closing in favor of #89929 since they seem to have figured it out.

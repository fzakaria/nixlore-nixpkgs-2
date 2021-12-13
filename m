From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyxt: 2.0.0 -> 2.2.3
Date: Mon, 13 Dec 2021 16:16:52 +0000
Message-ID: <127906.c992638206@nixpkgs.nixlore.dev>
In-Reply-To: <127906@nixpkgs.nixlore.dev>
References: <127906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127906#issuecomment-992638206
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails for me on `nixos-unstable` (rev `b0bf5f888d377dd2f36d90340df6dc9f035aaada`).

```
nix shell github:nixos/nixpkgs/355a6e4#nyxt                                 
error: builder for '/nix/store/wniml335xc7sv12z6nc2a2f0nyxnn3ws-lisp-nyxt-2.2.3.drv' failed with exit code 1;
       last 10 log lines:
       > (asdf:operate (quote asdf::compile-bundle-op) :nyxt)
       > (ignore-errors (asdf:operate (quote asdf::deploy-asd-op) :nyxt))
       >
       >       )") (:EVAL . "(quit)") (:QUIT)))
       > 39: (SB-IMPL::TOPLEVEL-INIT)
       > 40: ((FLET SB-UNIX::BODY :IN SB-IMPL::START-LISP))
       > 41: ((FLET "WITHOUT-INTERRUPTS-BODY-1" :IN SB-IMPL::START-LISP))
       > 42: (SB-IMPL::START-LISP)
       >
       > unhandled condition in --disable-debugger mode, quitting
       For full logs, run 'nix log /nix/store/wniml335xc7sv12z6nc2a2f0nyxnn3ws-lisp-nyxt-2.2.3.drv'.
error: 1 dependencies of derivation '/nix/store/ms55pn2qzjc13m9xasr6w69xp9qhpjkg-nyxt-2.2.3.drv' failed to build
```

I'll post a subsequent message with the entire log.

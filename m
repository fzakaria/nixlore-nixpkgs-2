From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.eio:_init_at_0.10;_mtime:_1.4.0_?= =?utf-8?q?=E2=86=92_2.0.0;_iomux_init_at_0.3;_domain-local-await:_init_at?= =?utf-8?q?_0.2.0?=
Date: Thu, 25 May 2023 05:53:53 +0000
Message-ID: <230270.c1562316305@nixpkgs.nixlore.dev>
In-Reply-To: <230270@nixpkgs.nixlore.dev>
References: <230270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230270#issuecomment-1562316305
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn’t build for me

```
error: builder for '/nix/store/kxymq9ji2vaii0r933f004a8pydpzlip-ocaml5.0.0-ocplib-endian-1.2.drv' failed with exit code 1;
       last 10 log lines:
       > File "src/dune", line 75, characters 26-31:
       > 75 |  (libraries ocplib_endian bytes))
       >                                ^^^^^
       > Error: Library "bytes" not found.
       > -> required by library "ocplib-endian.bigstring" in _build/default/src
       > -> required by _build/default/META.ocplib-endian
       > -> required by _build/install/default/lib/ocplib-endian/META
       > -> required by _build/default/ocplib-endian.install
       > -> required by alias install
       >
       For full logs, run 'nix log /nix/store/kxymq9ji2vaii0r933f004a8pydpzlip-ocaml5.0.0-ocplib-endian-1.2.drv'.
```

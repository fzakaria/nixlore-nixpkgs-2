From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.graphql=5Fppx:_1.0.1_=E2=86=92_1.?= =?utf-8?q?2.0?=
Date: Sun, 18 Jul 2021 10:55:39 +0000
Message-ID: <130475.c882037870@nixpkgs.nixlore.dev>
In-Reply-To: <130475@nixpkgs.nixlore.dev>
References: <130475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130475#issuecomment-882037870
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing with a project using the library, I got:

```
File "/nix/store/z00yjkrdp2mv12nkv0msblq1hxkp540f-ocaml4.10.2-graphql_ppx-1.2.0/lib/ocaml/4.10.2/site-lib/graphql_ppx/dune-package", line 9, characters 11-17:
9 |  (requires reason graphql_ppx.base ppxlib)
               ^^^^^^
Error: Library "reason" not found.
-> required by library "graphql_ppx" in
   /nix/store/z00yjkrdp2mv12nkv0msblq1hxkp540f-ocaml4.10.2-graphql_ppx-1.2.0/lib/ocaml/4.10.2/site-lib/graphql_ppx
```

This probably indicates that `reason` should be kept as part of the propagated dependencies.

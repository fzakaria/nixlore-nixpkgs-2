From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.graphql=5Fppx:_1.0.1_=E2=86=92_1.?= =?utf-8?q?2.0?=
Date: Sun, 18 Jul 2021 17:14:57 +0000
Message-ID: <130475.c882089370@nixpkgs.nixlore.dev>
In-Reply-To: <130475@nixpkgs.nixlore.dev>
References: <130475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130475#issuecomment-882089370
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR, this ppx seems to be broken since 92a1b57bb14d48311df9c1b98a60cd4e0b8408dc. I get:

```
Error: No ppx driver were found.
Hint: Try upgrading or reinstalling ocaml-migrate-parsetree.
```

when trying to use it.

This error disappears after this upgrade but the ppx also seems to be ignored. I'll try to look deeper into it tomorrow.

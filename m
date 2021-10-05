From: "bradrn" <bradrn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Libraries_built_with_GHCJS_aren=E2=80=99t_registered_in_nix?= =?utf-8?q?-shell?=
Date: Tue, 05 Oct 2021 02:58:16 +0000
Message-ID: <140583.c934016773@nixpkgs.nixlore.dev>
In-Reply-To: <140583@nixpkgs.nixlore.dev>
References: <140583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140583#issuecomment-934016773
X-GitHub-Login: bradrn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I simply changed the compiler in `shell.nix` and `default.nix`:
```diff
- { nixpkgs ? import <nixpkgs> {}, compiler ? "ghc8107" }:
+ { nixpkgs ? import <nixpkgs> {}, compiler ? "ghcjs" }:
```

From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/74] Fix broken CMake-generated pkg-config files
Date: Fri, 09 Sep 2022 23:49:20 +0000
Message-ID: <181875.c1242562429@nixpkgs.nixlore.dev>
In-Reply-To: <181875@nixpkgs.nixlore.dev>
References: <181875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181875#issuecomment-1242562429
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openalSoft` claims to fail patch hash after patch added in this PR. Does it work for you on `staging`?

```
$ nix build --no-link -f. openalSoft
...
error: hash mismatch in fixed-output derivation '/nix/store/2pmlpjzkd3yyayxkfnqhpl84mhbq9i7x-0bf2abae9b2121c3bc5a56dab30eca308136bc29.patch.drv':
         specified: sha256-QFio2LIEbF8VzLL8fRDRRusBkbtYV8qBGjLDbI+XEro=
            got:    sha256-IUm/5Aj8e1rTgvOL9wB08ilLWQXGPptfIRayMjkt2+A=
error (ignored): error: cannot unlink '/tmp/nix-build-util-linux-minimal-2.3
```

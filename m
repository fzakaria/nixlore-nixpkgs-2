From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.postFixupSignHook: use absolute path to codesign_allocate
Date: Sun, 09 Jan 2022 22:39:46 +0000
Message-ID: <148282.c1008437994@nixpkgs.nixlore.dev>
In-Reply-To: <148282@nixpkgs.nixlore.dev>
References: <148282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148282#issuecomment-1008437994
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is broken apparently:

```
output '/nix/store/6c0d8s1q70dbr73d7rjvlkvi1hlv3bnh-bootstrap-stage2-stdenv-darwin' is not allowed to refer to the following paths:
  /nix/store/0a7jd4wv0jicfn9czi136rir8wp6xnhm-cctools-port-949.0.1
  /nix/store/qwjr0yyapjjfcbw2mqp0ni97dbccjv12-ncurses-6.2
  /nix/store/xw2gjbxp31c01flxgnahsid2b0iva9sa-libtapi-1100.0.11
```

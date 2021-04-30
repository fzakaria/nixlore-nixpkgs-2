From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: Update Cargo hash
Date: Fri, 30 Apr 2021 17:59:55 +0000
Message-ID: <121278.c830265252@nixpkgs.nixlore.dev>
In-Reply-To: <121278@nixpkgs.nixlore.dev>
References: <121278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121278#issuecomment-830265252
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Are you pulling from the cache?
```
➜  nixpkgs git:(rust-cbindgen) export NIX_PATH=nixpkgs=`pwd`
➜  nixpkgs git:(rust-cbindgen) nix repl
Welcome to Nix version 2.3.10. Type :? for help.

nix-repl> nixpkgs = import <nixpkgs> {}

nix-repl> nixpkgs.rust-cbindgen.cargoSha256
"1ycvbdgd50l1nahq63zi9yp3793smkswlwhsqjrmws5b1fqzv9w0"

nix-repl> :b nixpkgs.rust-cbindgen
[2 built]

this derivation produced the following outputs:
  out -> /nix/store/wphn5ml19s0ygk2j30prbnkfqrnhc3wp-rust-cbindgen-0.18.0

nix-repl>
```

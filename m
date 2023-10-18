From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Wed, 18 Oct 2023 18:17:17 +0000
Message-ID: <212795.c1769086655@nixpkgs.nixlore.dev>
In-Reply-To: <212795@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#issuecomment-1769086655
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this on armv7 too:

```
warning: In file included from /nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/include/python3.10/Python.h:50,
warning:                  from /build/cryptography-41.0.3/src/rust/target/armv7-unknown-linux-gnueabihf/release/build/cryptography-cffi-1eecc4eb12ccf2f6/out/_opens>
warning: /nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/include/python3.10/pyport.h:746:2: error: #error "LONG_BIT definition appears wrong for platfo>
warning:   746 | #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
warning:       |  ^~~~~

error: failed to run custom build command for `cryptography-cffi v0.1.0 (/build/cryptography-41.0.3/src/rust/cryptography-cffi)`

```

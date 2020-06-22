From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Nightly is missing a library
Date: Mon, 22 Jun 2020 23:53:28 +0000
Message-ID: <91314.c647826182@nixpkgs.nixlore.dev>
In-Reply-To: <91314@nixpkgs.nixlore.dev>
References: <91314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91314#issuecomment-647826182
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extending the RPATH seems not to have worked
```
$ patchelf --print-rpath ~/.rustup/toolchains/nightly-x86_64-unknown-linux-gnu/bin/rustc
$ORIGIN/../lib:/nix/store/byijk75wjm55sjngzl2zls2hgrg49lal-zlib-1.2.11/lib
$ .rustup/toolchains/nightly-x86_64-unknown-linux-gnu/bin/rustc
.rustup/toolchains/nightly-x86_64-unknown-linux-gnu/bin/rustc: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory
```

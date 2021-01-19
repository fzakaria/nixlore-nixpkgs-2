From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [backport: 20.09] darwin (Big Sur): tbd based stdenv
Date: Tue, 19 Jan 2021 22:45:43 +0000
Message-ID: <105799.c763191677@nixpkgs.nixlore.dev>
In-Reply-To: <105799@nixpkgs.nixlore.dev>
References: <105799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105799#issuecomment-763191677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried building python3 without sandbox:

```
checking build system type... x86_64-apple-darwin19.6.0
checking host system type... x86_64-apple-darwin19.6.0
checking for a BSD-compatible install... /nix/store/ai232lgqxzkhwl0zd3pvprj3hdgab6v6-coreutils-8.31/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/ai232lgqxzkhwl0zd3pvprj3hdgab6v6-coreutils-8.31/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports the include directive... yes (GNU style)
checking for gcc... clang
checking whether the C compiler works... no
configure: error: in `/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-expat-2.2.8.drv-0/expat-2.2.8':
configure: error: C compiler cannot create executables
See `config.log' for more details
builder for '/nix/store/w4yqg2rch50rqpwqh1pz94863hbzi0iv-expat-2.2.8.drv' failed with exit code 77
cannot build derivation '/nix/store/bd1523xydp5mndb0d5qk8qw6vnsf8mbc-python3-3.8.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bd1523xydp5mndb0d5qk8qw6vnsf8mbc-python3-3.8.5.drv' failed
```

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] Improve c-ares packaging
Date: Thu, 13 Oct 2022 18:35:11 +0000
Message-ID: <191135.c1278024682@nixpkgs.nixlore.dev>
In-Reply-To: <191135@nixpkgs.nixlore.dev>
References: <191135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191135#issuecomment-1278024682
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

c-aresMinimal

```
#***************************************************************************
# Project        ___       __ _ _ __ ___  ___ 
#               / __|____ / _` | '__/ _ \/ __|
#              | (_|_____| (_| | | |  __/\__ \
#               \___|     \__,_|_|  \___||___/
#
prefix=/nix/store/h82dm9xkxhsirnbsgnaayx3ghc9bvzbi-c-ares-1.18.1
exec_prefix=${prefix}
libdir=/nix/store/h82dm9xkxhsirnbsgnaayx3ghc9bvzbi-c-ares-1.18.1/lib
includedir=/nix/store/6y1n5rja7q5fjzgvqknckgs5x8fz4c6b-c-ares-1.18.1-dev/include

Name: c-ares
URL: http://c-ares.org/
Description: asynchronous DNS lookup library
Version: 1.18.1
Requires: 
Requires.private: 
Cflags: -I${includedir} 
Libs: -L${libdir} -lcares
Libs.private: 
```

c-ares

```
#***************************************************************************
# Project        ___       __ _ _ __ ___  ___ 
#               / __|____ / _` | '__/ _ \/ __|
#              | (_|_____| (_| | | |  __/\__ \
#               \___|     \__,_|_|  \___||___/
#
prefix=/nix/store/6qjnsagabw6vf2vqvp6blc5rd6661kdx-c-ares-1.18.1
exec_prefix=${prefix}//nix/store/6qjnsagabw6vf2vqvp6blc5rd6661kdx-c-ares-1.18.1/bin
libdir=${prefix}//nix/store/6qjnsagabw6vf2vqvp6blc5rd6661kdx-c-ares-1.18.1/lib
includedir=/nix/store/pgvk94m98y2sq5x91mpz2nsm7pd2yqkp-c-ares-1.18.1-dev//nix/store/pgvk94m98y2sq5x91mpz2nsm7pd2yqkp-c-ares-1.18.1-dev/include

Name: c-ares
URL: https://c-ares.org/
Description: asynchronous DNS lookup library
Version: 1.18.1
Requires: 
Requires.private: 
Cflags: -I${includedir} 
Libs: -L${libdir} -lcares
Libs.private: 
```

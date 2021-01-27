From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fishnet
Date: Wed, 27 Jan 2021 18:59:24 +0000
Message-ID: <110678.c768501985@nixpkgs.nixlore.dev>
In-Reply-To: <110678@nixpkgs.nixlore.dev>
References: <110678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110678#issuecomment-768501985
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and starts for me on unstable. Though I had to replace your src.sha256 with `1i029dhv3swdyjgrcqp5hjx1jdhh99228qsm304gk1b83ciqz4zh`. Are you sure your downloaded sources were correct?

My working copy: [tu-maurice/nixpkgs@unstable/fishnet-2.2.2](https://github.com/tu-maurice/nixpkgs/tree/unstable/fishnet-2.2.2)


If I run it, it prints
```
#   _________         .    .
#  (..       \_    ,  |\  /|
#   \       O  \  /|  \ \/ /
#    \______    \/ |   \  /      _____ _     _     _   _      _
#       vvvv\    \ |   /  |     |  ___(_)___| |__ | \ | | ___| |_
#       \^^^^  ==   \_/   |     | |_  | / __| '_ \|  \| |/ _ \ __|
#        `\_   ===    \.  |     |  _| | \__ \ | | | |\  |  __/ |_
#        / /\_   \ /      |     |_|   |_|___/_| |_|_| \_|\___|\__| 2.2.2
#        |/   \_  \|      /
#               \________/      Distributed Stockfish analysis for lichess.org

### Configuration

Personal fishnet key (append ! to force, https://lichess.org/get-fishnet):
```

ldd says:
```
	linux-vdso.so.1 (0x00007ffc11baf000)
	libgcc_s.so.1 => /nix/store/m0xa5bz7vw7p43wi0jppvvi3c9vgqvp7-glibc-2.32-25/lib/libgcc_s.so.1 (0x00007f484bc9f000)
	libpthread.so.0 => /nix/store/m0xa5bz7vw7p43wi0jppvvi3c9vgqvp7-glibc-2.32-25/lib/libpthread.so.0 (0x00007f484bc7e000)
	libm.so.6 => /nix/store/m0xa5bz7vw7p43wi0jppvvi3c9vgqvp7-glibc-2.32-25/lib/libm.so.6 (0x00007f484bb3b000)
	libdl.so.2 => /nix/store/m0xa5bz7vw7p43wi0jppvvi3c9vgqvp7-glibc-2.32-25/lib/libdl.so.2 (0x00007f484bb36000)
	libc.so.6 => /nix/store/m0xa5bz7vw7p43wi0jppvvi3c9vgqvp7-glibc-2.32-25/lib/libc.so.6 (0x00007f484b975000)
	/nix/store/m0xa5bz7vw7p43wi0jppvvi3c9vgqvp7-glibc-2.32-25/lib/ld-linux-x86-64.so.2 => /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib64/ld-linux-x86-64.so.2 (0x00007f484cfc7000)
```

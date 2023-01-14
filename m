From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmpc: 1.2.1 -> 1.3.1
Date: Sat, 14 Jan 2023 17:31:57 +0000
Message-ID: <209285.c1382865430@nixpkgs.nixlore.dev>
In-Reply-To: <209285@nixpkgs.nixlore.dev>
References: <209285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209285#issuecomment-1382865430
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i found the mirror in -vvvvvv
```
waiting for children
sleeping 10 seconds
building of '/nix/store/i344lc4n7yyila83pl0xxydy0b48qp6q-mpc-1.3.1.tar.gz.drv!out' from .drv file: read 273 bytes
got header for 'https://ftpmirror.gnu.org/mpc/mpc-1.3.1.tar.gz': Date: Sat, 14 Jan 2023 17:17:42 GMT
got header for 'https://ftpmirror.gnu.org/mpc/mpc-1.3.1.tar.gz': Transfer-Encoding: chunked
waiting for children
sleeping 10 seconds
building of '/nix/store/i344lc4n7yyila83pl0xxydy0b48qp6q-mpc-1.3.1.tar.gz.drv!out' from .drv file: read 444 bytes
got header for 'https://ftpmirror.gnu.org/mpc/mpc-1.3.1.tar.gz': Connection: keep-alive
got header for 'https://ftpmirror.gnu.org/mpc/mpc-1.3.1.tar.gz': Location: https://www.nic.funet.fi/pub/gnu/ftp.gnu.org/pub/gnu/mpc/mpc-1.3.1
.tar.gz
got header for 'https://ftpmirror.gnu.org/mpc/mpc-1.3.1.tar.gz': X-Frame-Options: DENY
waiting for children
sleeping 10 seconds
building of '/nix/store/i344lc4n7yyila83pl0xxydy0b48qp6q-mpc-1.3.1.tar.gz.drv!out' from .drv file: read 458 bytes
got header for 'https://ftpmirror.gnu.org/mpc/mpc-1.3.1.tar.gz': X-Content-Type-Options: nosniff
got header for 'https://ftpmirror.gnu.org/mpc/mpc-1.3.1.tar.gz':
curl: Ignoring the response-body
waiting for children
sleeping 10 seconds
building of '/nix/store/i344lc4n7yyila83pl0xxydy0b48qp6q-mpc-1.3.1.tar.gz.drv!out' from .drv file: read 326 bytes
curl: Connection #0 to host ftpmirror.gnu.org left intact
curl: Issue another request to this URL: 'https://www.nic.funet.fi/pub/gnu/ftp.gnu.org/pub/gnu/mpc/mpc-1.3.1.tar.gz'
```

and i get the same wrong hash with
```
nix-prefetch-url "https://www.nic.funet.fi/pub/gnu/ftp.gnu.org/pub/gnu/mpc/mpc-1.3.1.tar.gz" --type sha256 | xargs nix hash to-sri --type sha256
```

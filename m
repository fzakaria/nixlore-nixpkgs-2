From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvBootstrapTools: Bundle all *.o files from libc
Date: Fri, 08 Sep 2023 17:38:17 +0000
Message-ID: <253760.c1712015407@nixpkgs.nixlore.dev>
In-Reply-To: <253760@nixpkgs.nixlore.dev>
References: <253760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253760#issuecomment-1712015407
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`readelf -l ./result/bin/bash`

before
`Elf file type is EXEC (Executable file)`
after
`Elf file type is DYN (Position-Independent Executable file)`

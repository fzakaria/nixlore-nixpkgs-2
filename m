From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tnat64: init at 0.05
Date: Wed, 05 May 2021 20:47:51 +0000
Message-ID: <121714.c832996682@nixpkgs.nixlore.dev>
In-Reply-To: <121714@nixpkgs.nixlore.dev>
References: <121714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121714#issuecomment-832996682
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that I get `AF_INET6` on my NixOS system. On my Darwin one running `nc` from Nixpkgs' `netcat-gnu` package (regular and `-openbsd` just exist immediately with return value `1`) doesn't seem to do anything different than running it without tnat64. `lsof -i` still says IPv4 and I don't know how to use `dtruss` to print any helpful syscall data like with `strace`.

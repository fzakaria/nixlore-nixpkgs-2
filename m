From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: don't embed timestamps into PE files to improve determinism
Date: Sun, 19 Mar 2023 05:48:51 +0000
Message-ID: <221913.c1475114517@nixpkgs.nixlore.dev>
In-Reply-To: <221913@nixpkgs.nixlore.dev>
References: <221913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221913#issuecomment-1475114517
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll need some king of `ranlib`, `dlltool` and `objcopy` handling. Let's sort the interface out upstream first and them implement it in `binutils-gdb` and `llvm-project`.

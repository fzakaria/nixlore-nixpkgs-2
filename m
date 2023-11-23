From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some `libc++abi` symbols are missing with LLVM12+'s `stdenv` on Darwin
Date: Thu, 23 Nov 2023 13:48:50 +0000
Message-ID: <166205.c1824469663@nixpkgs.nixlore.dev>
In-Reply-To: <166205@nixpkgs.nixlore.dev>
References: <166205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166205#issuecomment-1824469663
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we be doing this in the cc wrapper on darwin like we do on linux? It seems weird to require package maintainers to fix this package by package.

From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.wasi32.buildPackages.clang_12: wasm32-unknown-wasi-ld wrapper refers to non-existing file
Date: Wed, 19 May 2021 08:31:27 +0000
Message-ID: <123648.c843874695@nixpkgs.nixlore.dev>
In-Reply-To: <123648@nixpkgs.nixlore.dev>
References: <123648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123648#issuecomment-843874695
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess there is a `wasm-ld` in `pkgsCross.wasi32.buildPackages.lld_12`. So maybe `clang_12` shouldn’t be including that wrapper, or point to that one?

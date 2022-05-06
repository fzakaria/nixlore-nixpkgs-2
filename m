From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wasm-pack attempts to build or download and run executables.
Date: Fri, 06 May 2022 03:12:40 +0000
Message-ID: <156890.c1119221502@nixpkgs.nixlore.dev>
In-Reply-To: <156890@nixpkgs.nixlore.dev>
References: <156890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156890#issuecomment-1119221502
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some operations, `wasm-pack` also looks for `wasm-opt` from [`binaryen`](https://github.com/webassembly/binaryen), so if we're planning on making `wasm-pack` depend on `wasm-bindgen-cli` so it doesn't try to fetch it, it should also depend on `binaryen`.

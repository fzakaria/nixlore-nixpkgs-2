From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wasmtime: 0.21.0 -> 0.32.1
Date: Wed, 30 Mar 2022 18:12:36 +0000
Message-ID: <109571.c1083458192@nixpkgs.nixlore.dev>
In-Reply-To: <109571@nixpkgs.nixlore.dev>
References: <109571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109571#issuecomment-1083458192
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More information, it's the `fuzzing` crate the one that depends on v8:

https://github.com/bytecodealliance/wasmtime/blob/309002b02183e949c5977e998cd4ae6a66da7d84/crates/fuzzing/Cargo.toml#L25-L30

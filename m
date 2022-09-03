From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wasmtime: backport to release-22.05
Date: Sat, 03 Sep 2022 16:40:02 +0000
Message-ID: <187902.c1236161408@nixpkgs.nixlore.dev>
In-Reply-To: <187902@nixpkgs.nixlore.dev>
References: <187902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187902#issuecomment-1236161408
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/bytecodealliance/wasmtime/blob/main/RELEASES.md

does
> Some methods on the Config structure now return &mut Self instead of Result<&mut Self> since the validation is deferred until Engine::new: profiler, cranelift_flag_enable, cranelift_flag_set, max_wasm_stack, async_stack_size, and strategy. https://github.com/bytecodealliance/wasmtime/pull/4252 https://github.com/bytecodealliance/wasmtime/pull/4262

constitute a breaking change?

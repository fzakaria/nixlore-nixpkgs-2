From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: init at unstable-2023-04-06
Date: Wed, 19 Jul 2023 06:24:52 +0000
Message-ID: <225058.c1641489561@nixpkgs.nixlore.dev>
In-Reply-To: <225058@nixpkgs.nixlore.dev>
References: <225058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225058#issuecomment-1641489561
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's out of date. I try to update flake.nix to make it newer. <https://github.com/ggerganov/llama.cpp/pull/2270>
```
❯ tree result/
 result
├──  bin
│  ├──  baby-llama
│  ├──  benchmark
│  ├──  convert.py
│  ├──  embd-input-test
│  ├──  embedding
│  ├──  llama
│  ├──  llama-server
│  ├──  perplexity
│  ├──  q8dot
│  ├──  quantize
│  ├──  quantize-stats
│  ├──  save-load-state
│  ├──  simple
│  ├──  test-grad0
│  ├──  test-quantize-fns
│  ├──  test-quantize-perf
│  ├──  test-sampling
│  ├──  test-tokenizer-0
│  ├──  train-text-from-scratch
│  └──  vdot
└──  lib
   ├──  libggml_shared.so
   └──  libllama.so
```
> since it is very rapidly evolving.

Right, very very rapid.

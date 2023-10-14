From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Sat, 14 Oct 2023 13:47:08 +0000
Message-ID: <257760.c1762921150@nixpkgs.nixlore.dev>
In-Reply-To: <257760@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#issuecomment-1762921150
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I am unable (I run out of space while compiling rocblas and am too lazy to change my tmpfs setup for this) even with the fixes necessary (see code comment), I only tried the standard version and opencl support.
Both work and seem to be much more performant than the previous version, thanks for the effort again.
For others that quickly want to check whether it works, only GGUF models are supported in this version and they are not clearly labeled, for me a model that worked was `ollama run zephyr` (see https://github.com/jmorganca/ollama/issues/738#issuecomment-1758207870).

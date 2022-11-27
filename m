From: "neowsl" <neowsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bun fails at startup
Date: Sun, 27 Nov 2022 22:50:12 +0000
Message-ID: <202331.c1328359454@nixpkgs.nixlore.dev>
In-Reply-To: <202331@nixpkgs.nixlore.dev>
References: <202331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202331#issuecomment-1328359454
X-GitHub-Login: neowsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bun requires a CPU that has AVX2 instructions. See https://github.com/oven-sh/bun/issues/67
There is a build of Bun designed for other CPUs, `bun-baseline`, but it isn't in the Nix repositories.
Unfortunately, my machine has an older CPU without AVX2 so I can't run Bun either. Installing the executable directly from GitHub (https://github.com/oven-sh/bun/releases/download/bun-v0.2.2/bun-linux-x64-baseline.zip) results in an error with the linker or interpreter.
Hope this input helps

From: "ak-coram" <ak-coram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Sun, 01 Oct 2023 18:06:26 +0000
Message-ID: <257452.c1742155798@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1742155798
X-GitHub-Login: ak-coram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But perhaps someone on Linux would be able to fire up a run.

@purcell I can take it for a spin on Linux later today, I've tried nix-review yesterday and even the original old version of cl-duckdb was building fine so I think the cffi-libffi error was probably macOS specific (the [other PR](https://github.com/NixOS/nixpkgs/pull/258203#issuecomment-1742066971) couldn't reproduce it either). Perhaps the packages didn't build on macOS even before the DuckDB update.

I have some automated tests for the bindings on AArch64 via GH actions & emulation, so I don't think it's the architecture (these are admittedly only Linux / ECL). The CL bindings even work on my cheap Android phone via both ECL and SBCL.

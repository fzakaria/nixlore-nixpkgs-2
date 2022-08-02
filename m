From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wasienv and wasi-sdk to build webassembly packages (wasi)
Date: Tue, 02 Aug 2022 12:44:20 +0000
Message-ID: <182356.c1202457048@nixpkgs.nixlore.dev>
In-Reply-To: <182356@nixpkgs.nixlore.dev>
References: <182356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182356#issuecomment-1202457048
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, although I am not sure `wasi-sdk` is required either, since AFAIK it, in itself, is a wrapper around https://github.com/WebAssembly/wasi-libc, which is already packaged.

You can directly compile C for WASI, see some examples here https://github.com/enarx/codex/blob/390c4ca47d1f30de09f92def6e1ec27cb93c5726/flake.nix#L71-L80

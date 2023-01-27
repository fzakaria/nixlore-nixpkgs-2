From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.66.1 -> 1.67.0
Date: Fri, 27 Jan 2023 05:08:48 +0000
Message-ID: <212811.c1406028711@nixpkgs.nixlore.dev>
In-Reply-To: <212811@nixpkgs.nixlore.dev>
References: <212811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212811#issuecomment-1406028711
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
   Compiling dump_syms v2.1.1 (/build/source)
error: failed to parse bitcode for LTO module: Explicit gep type does not match pointee type of pointer operand (Producer: 'LLVM14.0.6' Reader: 'LLVM 14.0.6')

error: could not compile `reqwest` due to previous error
warning: build failed, waiting for other jobs to finish...
error: could not compile `dump_syms` due to previous error
```
it doesn't take long to bail out if you build `dump_syms` directly

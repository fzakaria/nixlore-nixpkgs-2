From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-lldb: Switch to LLDB from LLVM 13
Date: Fri, 29 Oct 2021 10:02:30 +0000
Message-ID: <143256.c954615035@nixpkgs.nixlore.dev>
In-Reply-To: <143256@nixpkgs.nixlore.dev>
References: <143256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143256#issuecomment-954615035
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we not just have to point to https://github.com/rust-lang/llvm-project/tree/rustc/13.0-2021-09-30 instead?

No. Currently rust-lang/llvm-project is just for forwarding later upstream patches into earlier version of LLVM shipped by rust, in order to fix rustc mis-compilation. It doesn't include things about lldb plugin.

vadimcn's llvm fork is originally based on https://github.com/rust-lang/lldb and migrated to new LLVMs, since the original project is abandoned due to, as I mentioned above, lldb upstream doesn't accept plugins anymore.

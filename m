From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: broaden explicit libc++abi linking for LLVM stdenv
Date: Tue, 26 Jul 2022 19:50:16 +0000
Message-ID: <181485.c1195911954@nixpkgs.nixlore.dev>
In-Reply-To: <181485@nixpkgs.nixlore.dev>
References: <181485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181485#issuecomment-1195911954
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Itaros Do you happen to know why this issue crops up when using LLVM 11 (the default in our Darwin stdenv) to compile LLVM 13, as does in Zig? Since this issue only occurs with LLVM >= 12, and we're compiling LLVM 13 with LLVM 11, I'm a bit lost on how this issue would occur.

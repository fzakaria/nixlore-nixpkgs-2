From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.bindgenHook: use the same clang/libclang as rustc
Date: Fri, 23 Dec 2022 22:47:42 +0000
Message-ID: <207352.c1364371921@nixpkgs.nixlore.dev>
In-Reply-To: <207352@nixpkgs.nixlore.dev>
References: <207352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207352#issuecomment-1364371921
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces the build time closure of rust packages using bindgenHook from two llvms to a single llvm.

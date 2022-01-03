From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] clang_{11,12,13,git}: enable RTTI
Date: Mon, 03 Jan 2022 22:49:59 +0000
Message-ID: <152054.c1004409286@nixpkgs.nixlore.dev>
In-Reply-To: <152054@nixpkgs.nixlore.dev>
References: <152054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152054#issuecomment-1004409286
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `castxml` does build on the current staging-next, which includes this. Regarding the llvm flags, my assumption was that clang is built as an LLVM tool using definitions from the LLVM's cmake files and that's why some LLVM_* flags work. I see the `set(LLVM_ENABLE_RTTI ON)` in the `LLVMConfig.cmake`. Could be still some issue with the order in which the flags are processed and the configuration is imported.

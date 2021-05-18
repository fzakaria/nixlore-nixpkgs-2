From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM output reorganization makes bfd unable to find LLVMGold.so
Date: Tue, 18 May 2021 15:46:32 +0000
Message-ID: <123361.c843284128@nixpkgs.nixlore.dev>
In-Reply-To: <123361@nixpkgs.nixlore.dev>
References: <123361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123361#issuecomment-843284128
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe just explain in a code comment "Clang looks relative the binary to find plugins, unfortunately."?

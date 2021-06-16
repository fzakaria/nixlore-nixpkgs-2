From: "sableseyler" <sableseyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM: Invalid value for `LLVM_INSTALL_PREFIX` due to incorrect number of `get_filename_component` lines in `LLVMConfig.cmake`
Date: Wed, 16 Jun 2021 23:49:32 +0000
Message-ID: <126583.c862806478@nixpkgs.nixlore.dev>
In-Reply-To: <126583@nixpkgs.nixlore.dev>
References: <126583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126583#issuecomment-862806478
X-GitHub-Login: sableseyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think Terra's going to stick with working around this. I looked a lot closer at that code and Nixpkgs' `gnu-install-dirs.patch`, and now I see what's going on here. Although we could possibly get what we need by ascending a few levels in the directory tree from `LLVM_LIBRARY_DIR`, that's still iffy and leans unpleasantly on the assumption of Clang being bundled with LLVM directly. Thank y'all for all the clarification and assistance.

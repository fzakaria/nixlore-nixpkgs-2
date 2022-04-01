From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_{15,16,17}.lldb: broken, "ModuleNotFoundError: No module named 'lldb'"
Date: Fri, 01 Apr 2022 16:15:46 +0000
Message-ID: <166604.c1086103692@nixpkgs.nixlore.dev>
In-Reply-To: <166604@nixpkgs.nixlore.dev>
References: <166604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166604#issuecomment-1086103692
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the file we check for is `_lldb.so` which is no longer installed.  See ae389b2450bd604a3f3bbe5b09b333b2d99801dd .

The `gnu-install-dirs.patch` from LLVM13 has python bits which apply (with offsets), maybe they're still needed?

cc @Ericson2314 (thanks, sorry!).

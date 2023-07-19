From: "gdinh" <gdinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Static link failure with LLVM, RISCV cross-compilation
Date: Wed, 19 Jul 2023 17:05:41 +0000
Message-ID: <244232.c1642449772@nixpkgs.nixlore.dev>
In-Reply-To: <244232@nixpkgs.nixlore.dev>
References: <244232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244232#issuecomment-1642449772
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing that out! Manually adding `glibc.static` to `buildInputs` seems to have fixed the build.

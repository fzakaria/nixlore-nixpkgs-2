From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14}: Disable tests on RISC-V
Date: Wed, 01 Feb 2023 02:55:43 +0000
Message-ID: <211728.c1411384078@nixpkgs.nixlore.dev>
In-Reply-To: <211728@nixpkgs.nixlore.dev>
References: <211728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211728#issuecomment-1411384078
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking as draft until I test out LLVM 15. Now LLD finally supports RISC-V linker relaxation so we may want to switch to that by default.

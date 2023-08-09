From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM.llvmPackages_16.compiler-rt-libc: fix build
Date: Wed, 09 Aug 2023 21:11:21 +0000
Message-ID: <238260.c1672155631@nixpkgs.nixlore.dev>
In-Reply-To: <238260@nixpkgs.nixlore.dev>
References: <238260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238260#issuecomment-1672155631
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#246577 fixes this by adding `-Wno-error=implicit-function-declaration` to the build flags of `compiler-rt`.
